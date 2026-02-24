// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VAULT';

  @override
  String get unlockVault => 'Unlock VAULT';

  @override
  String get welcomeToVault => 'Welcome to VAULT';

  @override
  String get createMasterPasswordSubtitle =>
      'Create a Master Password to protect your data.';

  @override
  String get masterPassword => 'Master Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get createVault => 'Create Vault';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockWithBiometrics => 'Unlock with Biometrics';

  @override
  String get forgotPasswordResetApp => 'Forgot Password? Reset App';

  @override
  String get incorrectPassword => 'Incorrect Password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get passwordVault => 'Password Vault';

  @override
  String get secureFileVault => 'Secure File Vault';

  @override
  String get academy => 'Academy';

  @override
  String get passwords => 'Passwords';

  @override
  String get fileVault => 'File Vault';

  @override
  String get learn => 'Learn';

  @override
  String get noPasswordsSaved => 'No passwords saved yet.';

  @override
  String get addFirstPassword => 'Add Your First Password';

  @override
  String get passwordCopied => 'Password copied';

  @override
  String get addPassword => 'Add Password';

  @override
  String get editPassword => 'Edit Password';

  @override
  String get serviceName => 'Service Name';

  @override
  String get serviceNameHint => 'e.g. Google, Facebook';

  @override
  String get usernameEmail => 'Username / Email';

  @override
  String get password => 'Password';

  @override
  String get pleaseEnterServiceName => 'Please enter a service name';

  @override
  String get pleaseEnterUsername => 'Please enter a username';

  @override
  String get pleaseEnterPassword => 'Please enter a password';

  @override
  String get hideGenerator => 'Hide Generator';

  @override
  String get generateStrongPassword => 'Generate Strong Password';

  @override
  String get save => 'Save';

  @override
  String get passwordGenerator => 'Password Generator';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get length => 'Length';

  @override
  String get uppercaseAZ => 'Uppercase (A-Z)';

  @override
  String get numbers09 => 'Numbers (0-9)';

  @override
  String get symbols => 'Symbols (!@#)';

  @override
  String get yourSecureVaultEmpty => 'Your Secure Vault is Empty';

  @override
  String get importFilesToEncrypt =>
      'Import files to encrypt them with AES-256';

  @override
  String get howItWorks => 'How It Works';

  @override
  String get howItWorksContent =>
      '• Files are encrypted using AES-256\n• Stored securely in the app sandbox\n• Accessible only through this vault\n• Decrypted temporarily for viewing';

  @override
  String get importFile => 'Import File';

  @override
  String get fileEncryptedAdded => 'File encrypted and added to vault!';

  @override
  String get failedToDecrypt => 'Failed to decrypt file.';

  @override
  String get deleteEncryptedFile => 'Delete Encrypted File';

  @override
  String deleteFileConfirm(String fileName) {
    return 'Permanently delete \"$fileName\" from the vault?';
  }

  @override
  String get encrypted => 'Encrypted';

  @override
  String get viewFile => 'View File';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get settings => 'Settings';

  @override
  String get security => 'SECURITY';

  @override
  String get biometricUnlock => 'Biometric Unlock';

  @override
  String get biometricUseFingerprint => 'Use FaceID or fingerprint to unlock';

  @override
  String get biometricNotAvailable => 'Not available on this device';

  @override
  String get biometricEnabled => 'Biometric login enabled!';

  @override
  String get biometricDisabled => 'Biometric login disabled.';

  @override
  String get incorrectPasswordShort => 'Incorrect password.';

  @override
  String get confirmMasterPassword => 'Confirm Master Password';

  @override
  String get about => 'ABOUT';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get encryption => 'Encryption';

  @override
  String get encryptionType => 'AES-256 / SHA-256';

  @override
  String get storage => 'Storage';

  @override
  String get storageType => '100% Local (Offline)';

  @override
  String get resetApplication => 'Reset Application';

  @override
  String get resetWarning =>
      'This will permanently delete ALL your data:\n\n• All saved passwords\n• All encrypted files in the vault\n• Master password\n• Biometric settings\n\nThis action CANNOT be undone.';

  @override
  String get resetEverything => 'Reset Everything';

  @override
  String get authenticateToAccess => 'Authenticate to access VAULT';

  @override
  String get driveEncryptedLocked => 'Drive Encrypted & Locked';

  @override
  String get driveEncryptedUnlocked => 'Drive Encrypted & Unlocked';

  @override
  String get driveNotEncrypted => 'Drive Not Encrypted';

  @override
  String get localDataVolume => 'Local Data Volume (C:)';

  @override
  String processing(int percent) {
    return '$percent% Processing...';
  }

  @override
  String get whyEncrypt => 'Why Encrypt?';

  @override
  String get whyEncryptContent =>
      'Encrypted data cannot be read without the correct key (password). Even if someone steals your device, your data remains safe.';

  @override
  String get turnOnBitLocker => 'Turn On BitLocker';

  @override
  String get enterDrivePassword => 'Enter Drive Password';

  @override
  String get invalidPasswordSimulation =>
      'Invalid Password (Simulation: Enter anything)';

  @override
  String get unlockDrive => 'Unlock Drive';

  @override
  String get protectedFiles => 'Protected Files:';

  @override
  String get lockDrive => 'Lock Drive';

  @override
  String get turnOffBitLocker => 'Turn Off BitLocker (Decrypt)';

  @override
  String get eduEncryptionTitle => 'Encryption';

  @override
  String get eduEncryptionDesc =>
      'The process of converting information into a secret code.';

  @override
  String get eduEncryptionContent =>
      '# What is Encryption?\n\nEncryption is a method that makes data unreadable for anyone who doesn\'t have the decryption key (password or digital key).\n\n## Symmetric vs Asymmetric\n- **Symmetric (AES)**: The same key is used to encrypt and decrypt. Very fast, used for encrypting hard drives or password databases (like in this app).\n- **Asymmetric (RSA)**: A public key encrypts, a private key decrypts. Used for secure internet communications (HTTPS).\n\nIn VAULT, we use AES (Advanced Encryption Standard) to protect your passwords.';

  @override
  String get eduHashTitle => 'Hash';

  @override
  String get eduHashDesc =>
      'A unique digital fingerprint of a file or password.';

  @override
  String get eduHashContent =>
      '# Hashing\n\nUnlike encryption, hashing is irreversible. You cannot recover the original password from its hash.\n\n## What is it for?\nIt\'s ideal for storing passwords. When a user logs in, the system hashes the entered password and compares it with the stored hash. If they match, the password is correct.\n\n## SHA-256\nWe use SHA-256 in this app to verify your Master Password without ever storing it in plain text.';

  @override
  String get eduBruteForceTitle => 'Brute Force Attack';

  @override
  String get eduBruteForceDesc =>
      'Trying all possible combinations to find a password.';

  @override
  String get eduBruteForceContent =>
      '# Brute Force Attack\n\nA hacking method that consists of testing all possible combinations (aaaa, aaab, aaac...) until finding the right one.\n\n## How to protect yourself?\n1. **Length**: The longer a password, the more combinations. An 8-character password can be cracked instantly. 12 characters or more is recommended.\n2. **Complexity**: Mixing uppercase, lowercase, numbers, and symbols greatly increases the number of possibilities.\n3. **Throttling**: Waiting a few seconds after a failed attempt to prevent rapid testing.';

  @override
  String get eduGdprTitle => 'GDPR';

  @override
  String get eduGdprDesc => 'General Data Protection Regulation.';

  @override
  String get eduGdprContent =>
      '# GDPR\n\nA European law that protects citizens\' personal data.\n\n## Key Principles:\n1. **Consent**: The user must clearly agree to the collection of their data.\n2. **Right to be forgotten**: You can request the deletion of your data.\n3. **Minimization**: A company should only collect what is strictly necessary (no \"just in case\" collection).\n4. **Security**: Companies must protect data (encryption, restricted access).\n\nThis app complies with GDPR by storing everything locally on your phone, without sending anything to external servers.';

  @override
  String get eduBestPracticesTitle => 'Best Practices';

  @override
  String get eduBestPracticesDesc => 'Tips to secure your digital life.';

  @override
  String get eduBestPracticesContent =>
      '# The 10 Commandments of Security\n\n1. Never reuse the same password.\n2. Use a password manager (like VAULT!).\n3. Enable two-factor authentication (2FA) wherever possible.\n4. Update your software regularly.\n5. Beware of unknown emails (Phishing).\n6. Lock your screen when you leave your workstation.\n7. Don\'t plug in USB drives found on the ground.\n8. Use an antivirus.\n9. Make regular backups.\n10. Never share your passwords.';
}
