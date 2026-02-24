import 'dart:typed_data';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'package:path/path.dart' as p;
import '../services/encryption_service.dart';
import '../services/auth_service.dart';

/// Metadata for an encrypted file stored in the vault
class VaultFile {
  final String id;
  final String originalName;
  final String encryptedFileName;
  final int originalSize;
  final DateTime addedAt;

  VaultFile({
    required this.id,
    required this.originalName,
    required this.encryptedFileName,
    required this.originalSize,
    required this.addedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'originalName': originalName,
    'encryptedFileName': encryptedFileName,
    'originalSize': originalSize,
    'addedAt': addedAt.toIso8601String(),
  };

  factory VaultFile.fromJson(Map<String, dynamic> json) => VaultFile(
    id: json['id'],
    originalName: json['originalName'],
    encryptedFileName: json['encryptedFileName'],
    originalSize: json['originalSize'],
    addedAt: DateTime.parse(json['addedAt']),
  );
}

class FileVaultProvider extends ChangeNotifier {
  final AuthService _authService;
  List<VaultFile> _files = [];
  bool _isLoading = false;

  FileVaultProvider(this._authService);

  List<VaultFile> get files => _files;
  bool get isLoading => _isLoading;

  /// Directory where encrypted files are stored
  Future<Directory> get _vaultDir async {
    final appDir = await getApplicationDocumentsDirectory();
    final vaultDir = Directory('${appDir.path}/vault');
    if (!await vaultDir.exists()) {
      await vaultDir.create(recursive: true);
    }
    return vaultDir;
  }

  /// Metadata file (encrypted JSON list of VaultFile)
  Future<File> get _metadataFile async {
    final dir = await _vaultDir;
    return File('${dir.path}/vault_meta.enc');
  }

  /// Load vault metadata
  Future<void> loadVault() async {
    if (!_authService.isAuthenticated || _authService.sessionKey == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final metaFile = await _metadataFile;
      if (await metaFile.exists()) {
        final encryptedBytes = await metaFile.readAsBytes();
        if (encryptedBytes.isNotEmpty) {
          final decryptedBytes = EncryptionService.decryptBytes(
            encryptedBytes, _authService.sessionKey!,
          );
          final jsonStr = utf8.decode(decryptedBytes);
          final List<dynamic> jsonList = jsonDecode(jsonStr);
          _files = jsonList.map((e) => VaultFile.fromJson(e)).toList();
        }
      }
    } catch (e) {
      debugPrint("Error loading vault: $e");
      _files = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Save vault metadata (encrypted)
  Future<void> _saveMetadata() async {
    if (!_authService.isAuthenticated || _authService.sessionKey == null) return;

    try {
      final metaFile = await _metadataFile;
      final jsonStr = jsonEncode(_files.map((e) => e.toJson()).toList());
      final encryptedBytes = EncryptionService.encryptBytes(
        Uint8List.fromList(utf8.encode(jsonStr)),
        _authService.sessionKey!,
      );
      await metaFile.writeAsBytes(encryptedBytes);
    } catch (e) {
      debugPrint("Error saving vault metadata: $e");
    }
  }

  /// Import and encrypt a file into the vault
  Future<void> importFile(String sourcePath) async {
    if (_authService.sessionKey == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final sourceFile = File(sourcePath);
      final originalBytes = await sourceFile.readAsBytes();
      final originalName = p.basename(sourcePath);
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      final encryptedFileName = '$id.enc';

      // Encrypt the file
      final encryptedBytes = EncryptionService.encryptBytes(
        originalBytes, _authService.sessionKey!,
      );

      // Save encrypted file to vault directory
      final dir = await _vaultDir;
      final encryptedFile = File('${dir.path}/$encryptedFileName');
      await encryptedFile.writeAsBytes(encryptedBytes);

      // Add metadata
      final vaultFile = VaultFile(
        id: id,
        originalName: originalName,
        encryptedFileName: encryptedFileName,
        originalSize: originalBytes.length,
        addedAt: DateTime.now(),
      );

      _files.add(vaultFile);
      await _saveMetadata();
    } catch (e) {
      debugPrint("Error importing file: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Decrypt a file to a temporary location for viewing
  Future<String?> decryptFileForViewing(VaultFile vaultFile) async {
    if (_authService.sessionKey == null) return null;

    try {
      final dir = await _vaultDir;
      final encryptedFile = File('${dir.path}/${vaultFile.encryptedFileName}');
      final encryptedBytes = await encryptedFile.readAsBytes();

      final decryptedBytes = EncryptionService.decryptBytes(
        encryptedBytes, _authService.sessionKey!,
      );

      // Save to temp directory
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/${vaultFile.originalName}');
      await tempFile.writeAsBytes(decryptedBytes);

      return tempFile.path;
    } catch (e) {
      debugPrint("Error decrypting file: $e");
      return null;
    }
  }

  /// Delete a file from the vault
  Future<void> deleteFile(String id) async {
    try {
      final vaultFile = _files.firstWhere((f) => f.id == id);
      final dir = await _vaultDir;
      final encryptedFile = File('${dir.path}/${vaultFile.encryptedFileName}');
      if (await encryptedFile.exists()) {
        await encryptedFile.delete();
      }
      _files.removeWhere((f) => f.id == id);
      await _saveMetadata();
      notifyListeners();
    } catch (e) {
      debugPrint("Error deleting file: $e");
    }
  }

  /// Delete ALL vault files and metadata (for factory reset)
  Future<void> deleteAll() async {
    try {
      final dir = await _vaultDir;
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
      _files = [];
      notifyListeners();
    } catch (e) {
      debugPrint("Error deleting vault: $e");
    }
  }
}
