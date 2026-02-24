import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import '../models/password_entry.dart';
import '../services/auth_service.dart';

class PasswordProvider extends ChangeNotifier {
  final AuthService _authService;
  List<PasswordEntry> _passwords = [];
  bool _isLoading = false;

  PasswordProvider(this._authService);

  List<PasswordEntry> get passwords => _passwords;
  bool get isLoading => _isLoading;

  Future<File> get _localFile async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/vault.json');
  }

  Future<void> loadPasswords() async {
    if (!_authService.isAuthenticated || _authService.sessionKey == null) return;
    
    _isLoading = true;
    notifyListeners();

    try {
      final file = await _localFile;
      if (await file.exists()) {
        final encryptedContent = await file.readAsString();
        if (encryptedContent.isEmpty) {
             _passwords = [];
        } else {
            final parts = encryptedContent.split(':');
            final iv = encrypt.IV.fromBase64(parts[0]);
            final encryptedData = encrypt.Encrypted.fromBase64(parts[1]);
            
            final encrypter = encrypt.Encrypter(encrypt.AES(_authService.sessionKey!));
            final decrypted = encrypter.decrypt(encryptedData, iv: iv);
            
            final List<dynamic> jsonList = jsonDecode(decrypted);
            _passwords = jsonList.map((e) => PasswordEntry.fromJson(e)).toList();
        }
      }
    } catch (e) {
      debugPrint("Error loading passwords: $e");
      // If error (e.g. wrong key/corruption), list is empty. 
      // Ideally show error to user.
      _passwords = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addPassword(PasswordEntry entry) async {
    _passwords.add(entry);
    await _saveToDisk();
    notifyListeners();
  }

  Future<void> updatePassword(PasswordEntry entry) async {
    final index = _passwords.indexWhere((p) => p.id == entry.id);
    if (index != -1) {
      _passwords[index] = entry;
      await _saveToDisk();
      notifyListeners();
    }
  }

  Future<void> deletePassword(String id) async {
    _passwords.removeWhere((p) => p.id == id);
    await _saveToDisk();
    notifyListeners();
  }

  Future<void> _saveToDisk() async {
    if (!_authService.isAuthenticated || _authService.sessionKey == null) return;

    try {
      final file = await _localFile;
      final jsonStr = jsonEncode(_passwords.map((e) => e.toJson()).toList());
      
      final iv = encrypt.IV.fromLength(16);
      final encrypter = encrypt.Encrypter(encrypt.AES(_authService.sessionKey!));
      final encrypted = encrypter.encrypt(jsonStr, iv: iv);
      
      await file.writeAsString('${iv.base64}:${encrypted.base64}');
    } catch (e) {
      debugPrint("Error saving passwords: $e");
    }
  }
}
