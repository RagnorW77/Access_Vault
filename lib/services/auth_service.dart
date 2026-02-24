import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/foundation.dart';
import 'secure_storage_service.dart';
import 'encryption_service.dart';

class AuthService extends ChangeNotifier {
  final SecureStorageService _storageService = SecureStorageService();
  bool _isAuthenticated = false;
  encrypt.Key? _sessionKey; // Key derived from master password, kept in memory

  bool get isAuthenticated => _isAuthenticated;
  encrypt.Key? get sessionKey => _sessionKey;

  Future<bool> isMasterPasswordSet() async {
    return await _storageService.hasMasterPassword();
  }

  Future<void> setMasterPassword(String password) async {
    final hashedPassword = _hashPassword(password);
    await _storageService.write('master_password_hash', hashedPassword);
    
    // Set session key
    _sessionKey = EncryptionService.deriveKey(password);
    _isAuthenticated = true;
    notifyListeners();
  }

  Future<bool> login(String password) async {
    final storedHash = await _storageService.read('master_password_hash');
    if (storedHash == null) return false;

    final inputHash = _hashPassword(password);
    if (inputHash == storedHash) {
      _sessionKey = EncryptionService.deriveKey(password);
      _isAuthenticated = true;
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  void logout() {
    _isAuthenticated = false;
    _sessionKey = null; // Clear key from memory
    notifyListeners();
  }

  String _hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }
}
