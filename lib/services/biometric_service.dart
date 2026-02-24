import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';
import 'secure_storage_service.dart';

class BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();
  final SecureStorageService _storageService = SecureStorageService();

  /// Check if the device supports any biometrics
  Future<bool> isDeviceSupported() async {
    try {
      return await _localAuth.isDeviceSupported();
    } on PlatformException {
      return false;
    }
  }

  /// Check if any biometrics are enrolled on the device
  Future<bool> canCheckBiometrics() async {
    try {
      return await _localAuth.canCheckBiometrics;
    } on PlatformException {
      return false;
    }
  }

  /// Get available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } on PlatformException {
      return [];
    }
  }

  /// Authenticate with biometrics
  Future<bool> authenticate({required String localizedReason}) async {
    try {
      return await _localAuth.authenticate(
        localizedReason: localizedReason,
      );
    } on PlatformException {
      return false;
    }
  }

  /// Enable biometric login by storing the master password securely
  Future<void> enableBiometric(String masterPassword) async {
    await _storageService.write('biometric_enabled', 'true');
    // Store the master password encrypted for biometric access
    // FlutterSecureStorage on Android uses Keystore, on iOS uses Keychain
    await _storageService.write('biometric_password', masterPassword);
  }

  /// Disable biometric login
  Future<void> disableBiometric() async {
    await _storageService.write('biometric_enabled', 'false');
    await _storageService.delete('biometric_password');
  }

  /// Check if biometric login is enabled
  Future<bool> isBiometricEnabled() async {
    final value = await _storageService.read('biometric_enabled');
    return value == 'true';
  }

  /// Get the stored password after biometric auth
  Future<String?> getBiometricPassword() async {
    return await _storageService.read('biometric_password');
  }
}
