import 'package:flutter/material.dart';
import 'dart:async';

class EncryptionProvider extends ChangeNotifier {
  bool _isEncrypted = false; // Is the drive encrypted?
  bool _isLocked = false;    // Is the drive currently locked (if encrypted)?
  bool _isProcessing = false; // Is an operation in progress?
  double _progress = 0.0;    // Progress of encryption/decryption

  bool get isEncrypted => _isEncrypted;
  bool get isLocked => _isLocked;
  bool get isProcessing => _isProcessing;
  double get progress => _progress;

  // Mock Data that is protected
  final List<String> _protectedFiles = [
    "confidential_report.pdf",
    "salary_data.xlsx",
    "project_blue_print.docx",
    "private_photos_backup.zip"
  ];

  List<String> get files => _isLocked ? [] : _protectedFiles;

  // Simulate BitLocker Encryption Process
  Future<void> enableEncryption() async {
    _isProcessing = true;
    notifyListeners();

    // Simulate time-consuming process
    for (int i = 0; i <= 10; i++) {
      await Future.delayed(const Duration(seconds: 1)); // 10 seconds total
      _progress = i / 10;
      notifyListeners();
    }

    _isEncrypted = true;
    _isLocked = false; // Initially unlocked after encryption until restart/lock
    _isProcessing = false;
    _progress = 0.0;
    notifyListeners();
  }

  // Simulate Decryption
  Future<void> disableEncryption() async {
    _isProcessing = true;
    notifyListeners();

    for (int i = 0; i <= 10; i++) {
      await Future.delayed(const Duration(seconds: 1));
      _progress = i / 10;
      notifyListeners();
    }

    _isEncrypted = false;
    _isLocked = false;
    _isProcessing = false;
    _progress = 0.0;
    notifyListeners();
  }

  void lockDrive() {
    if (_isEncrypted) {
      _isLocked = true;
      notifyListeners();
    }
  }

  bool unlockDrive(String password) {
    // For simulation, we just check if password is not empty or matches a specific mock rule
    // In real app, this would use the Key derived from password to attempt decryption
    if (password.isNotEmpty) {
      _isLocked = false;
      notifyListeners();
      return true;
    }
    return false;
  }
}
