import 'package:encrypt/encrypt.dart' as encrypt;
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'dart:typed_data';

class EncryptionService {
  /// Derive a 32-byte AES key from a password using SHA-256
  static encrypt.Key deriveKey(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return encrypt.Key(Uint8List.fromList(digest.bytes));
  }

  // ─── String Encryption (for passwords vault) ───

  static String encryptData(String plainText, String password) {
    final key = deriveKey(password);
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return '${iv.base64}:${encrypted.base64}';
  }

  static String decryptData(String encryptedData, String password) {
    try {
      final parts = encryptedData.split(':');
      if (parts.length != 2) return 'Error: Invalid format';
      final iv = encrypt.IV.fromBase64(parts[0]);
      final encrypted = encrypt.Encrypted.fromBase64(parts[1]);
      final key = deriveKey(password);
      final encrypter = encrypt.Encrypter(encrypt.AES(key));
      return encrypter.decrypt(encrypted, iv: iv);
    } catch (e) {
      return 'Error: Decryption failed';
    }
  }

  // ─── Binary (File) Encryption ───

  /// Encrypts raw bytes (e.g. a file). Returns IV (16 bytes) prepended to ciphertext.
  static Uint8List encryptBytes(Uint8List data, encrypt.Key key) {
    final iv = encrypt.IV.fromLength(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final encrypted = encrypter.encryptBytes(data, iv: iv);
    // Prepend IV to encrypted data for storage
    final result = Uint8List(16 + encrypted.bytes.length);
    result.setRange(0, 16, iv.bytes);
    result.setRange(16, result.length, encrypted.bytes);
    return result;
  }

  /// Decrypts raw bytes. Expects IV (first 16 bytes) + ciphertext.
  static Uint8List decryptBytes(Uint8List data, encrypt.Key key) {
    final iv = encrypt.IV(data.sublist(0, 16));
    final encrypted = encrypt.Encrypted(data.sublist(16));
    final encrypter = encrypt.Encrypter(encrypt.AES(key));
    final decrypted = encrypter.decryptBytes(encrypted, iv: iv);
    return Uint8List.fromList(decrypted);
  }
}
