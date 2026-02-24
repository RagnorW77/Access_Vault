import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'VAULT'**
  String get appTitle;

  /// No description provided for @unlockVault.
  ///
  /// In en, this message translates to:
  /// **'Unlock VAULT'**
  String get unlockVault;

  /// No description provided for @welcomeToVault.
  ///
  /// In en, this message translates to:
  /// **'Welcome to VAULT'**
  String get welcomeToVault;

  /// No description provided for @createMasterPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a Master Password to protect your data.'**
  String get createMasterPasswordSubtitle;

  /// No description provided for @masterPassword.
  ///
  /// In en, this message translates to:
  /// **'Master Password'**
  String get masterPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @createVault.
  ///
  /// In en, this message translates to:
  /// **'Create Vault'**
  String get createVault;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @unlockWithBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Biometrics'**
  String get unlockWithBiometrics;

  /// No description provided for @forgotPasswordResetApp.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password? Reset App'**
  String get forgotPasswordResetApp;

  /// No description provided for @incorrectPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Password'**
  String get incorrectPassword;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordVault.
  ///
  /// In en, this message translates to:
  /// **'Password Vault'**
  String get passwordVault;

  /// No description provided for @secureFileVault.
  ///
  /// In en, this message translates to:
  /// **'Secure File Vault'**
  String get secureFileVault;

  /// No description provided for @academy.
  ///
  /// In en, this message translates to:
  /// **'Academy'**
  String get academy;

  /// No description provided for @passwords.
  ///
  /// In en, this message translates to:
  /// **'Passwords'**
  String get passwords;

  /// No description provided for @fileVault.
  ///
  /// In en, this message translates to:
  /// **'File Vault'**
  String get fileVault;

  /// No description provided for @learn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learn;

  /// No description provided for @noPasswordsSaved.
  ///
  /// In en, this message translates to:
  /// **'No passwords saved yet.'**
  String get noPasswordsSaved;

  /// No description provided for @addFirstPassword.
  ///
  /// In en, this message translates to:
  /// **'Add Your First Password'**
  String get addFirstPassword;

  /// No description provided for @passwordCopied.
  ///
  /// In en, this message translates to:
  /// **'Password copied'**
  String get passwordCopied;

  /// No description provided for @addPassword.
  ///
  /// In en, this message translates to:
  /// **'Add Password'**
  String get addPassword;

  /// No description provided for @editPassword.
  ///
  /// In en, this message translates to:
  /// **'Edit Password'**
  String get editPassword;

  /// No description provided for @serviceName.
  ///
  /// In en, this message translates to:
  /// **'Service Name'**
  String get serviceName;

  /// No description provided for @serviceNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Google, Facebook'**
  String get serviceNameHint;

  /// No description provided for @usernameEmail.
  ///
  /// In en, this message translates to:
  /// **'Username / Email'**
  String get usernameEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @pleaseEnterServiceName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a service name'**
  String get pleaseEnterServiceName;

  /// No description provided for @pleaseEnterUsername.
  ///
  /// In en, this message translates to:
  /// **'Please enter a username'**
  String get pleaseEnterUsername;

  /// No description provided for @pleaseEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get pleaseEnterPassword;

  /// No description provided for @hideGenerator.
  ///
  /// In en, this message translates to:
  /// **'Hide Generator'**
  String get hideGenerator;

  /// No description provided for @generateStrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Generate Strong Password'**
  String get generateStrongPassword;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @passwordGenerator.
  ///
  /// In en, this message translates to:
  /// **'Password Generator'**
  String get passwordGenerator;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @uppercaseAZ.
  ///
  /// In en, this message translates to:
  /// **'Uppercase (A-Z)'**
  String get uppercaseAZ;

  /// No description provided for @numbers09.
  ///
  /// In en, this message translates to:
  /// **'Numbers (0-9)'**
  String get numbers09;

  /// No description provided for @symbols.
  ///
  /// In en, this message translates to:
  /// **'Symbols (!@#)'**
  String get symbols;

  /// No description provided for @yourSecureVaultEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your Secure Vault is Empty'**
  String get yourSecureVaultEmpty;

  /// No description provided for @importFilesToEncrypt.
  ///
  /// In en, this message translates to:
  /// **'Import files to encrypt them with AES-256'**
  String get importFilesToEncrypt;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How It Works'**
  String get howItWorks;

  /// No description provided for @howItWorksContent.
  ///
  /// In en, this message translates to:
  /// **'• Files are encrypted using AES-256\n• Stored securely in the app sandbox\n• Accessible only through this vault\n• Decrypted temporarily for viewing'**
  String get howItWorksContent;

  /// No description provided for @importFile.
  ///
  /// In en, this message translates to:
  /// **'Import File'**
  String get importFile;

  /// No description provided for @fileEncryptedAdded.
  ///
  /// In en, this message translates to:
  /// **'File encrypted and added to vault!'**
  String get fileEncryptedAdded;

  /// No description provided for @failedToDecrypt.
  ///
  /// In en, this message translates to:
  /// **'Failed to decrypt file.'**
  String get failedToDecrypt;

  /// No description provided for @deleteEncryptedFile.
  ///
  /// In en, this message translates to:
  /// **'Delete Encrypted File'**
  String get deleteEncryptedFile;

  /// No description provided for @deleteFileConfirm.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{fileName}\" from the vault?'**
  String deleteFileConfirm(String fileName);

  /// No description provided for @encrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get encrypted;

  /// No description provided for @viewFile.
  ///
  /// In en, this message translates to:
  /// **'View File'**
  String get viewFile;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'SECURITY'**
  String get security;

  /// No description provided for @biometricUnlock.
  ///
  /// In en, this message translates to:
  /// **'Biometric Unlock'**
  String get biometricUnlock;

  /// No description provided for @biometricUseFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Use FaceID or fingerprint to unlock'**
  String get biometricUseFingerprint;

  /// No description provided for @biometricNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get biometricNotAvailable;

  /// No description provided for @biometricEnabled.
  ///
  /// In en, this message translates to:
  /// **'Biometric login enabled!'**
  String get biometricEnabled;

  /// No description provided for @biometricDisabled.
  ///
  /// In en, this message translates to:
  /// **'Biometric login disabled.'**
  String get biometricDisabled;

  /// No description provided for @incorrectPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get incorrectPasswordShort;

  /// No description provided for @confirmMasterPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Master Password'**
  String get confirmMasterPassword;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get version;

  /// No description provided for @encryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get encryption;

  /// No description provided for @encryptionType.
  ///
  /// In en, this message translates to:
  /// **'AES-256 / SHA-256'**
  String get encryptionType;

  /// No description provided for @storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// No description provided for @storageType.
  ///
  /// In en, this message translates to:
  /// **'100% Local (Offline)'**
  String get storageType;

  /// No description provided for @resetApplication.
  ///
  /// In en, this message translates to:
  /// **'Reset Application'**
  String get resetApplication;

  /// No description provided for @resetWarning.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete ALL your data:\n\n• All saved passwords\n• All encrypted files in the vault\n• Master password\n• Biometric settings\n\nThis action CANNOT be undone.'**
  String get resetWarning;

  /// No description provided for @resetEverything.
  ///
  /// In en, this message translates to:
  /// **'Reset Everything'**
  String get resetEverything;

  /// No description provided for @authenticateToAccess.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to access VAULT'**
  String get authenticateToAccess;

  /// No description provided for @driveEncryptedLocked.
  ///
  /// In en, this message translates to:
  /// **'Drive Encrypted & Locked'**
  String get driveEncryptedLocked;

  /// No description provided for @driveEncryptedUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Drive Encrypted & Unlocked'**
  String get driveEncryptedUnlocked;

  /// No description provided for @driveNotEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Drive Not Encrypted'**
  String get driveNotEncrypted;

  /// No description provided for @localDataVolume.
  ///
  /// In en, this message translates to:
  /// **'Local Data Volume (C:)'**
  String get localDataVolume;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Processing...'**
  String processing(int percent);

  /// No description provided for @whyEncrypt.
  ///
  /// In en, this message translates to:
  /// **'Why Encrypt?'**
  String get whyEncrypt;

  /// No description provided for @whyEncryptContent.
  ///
  /// In en, this message translates to:
  /// **'Encrypted data cannot be read without the correct key (password). Even if someone steals your device, your data remains safe.'**
  String get whyEncryptContent;

  /// No description provided for @turnOnBitLocker.
  ///
  /// In en, this message translates to:
  /// **'Turn On BitLocker'**
  String get turnOnBitLocker;

  /// No description provided for @enterDrivePassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Drive Password'**
  String get enterDrivePassword;

  /// No description provided for @invalidPasswordSimulation.
  ///
  /// In en, this message translates to:
  /// **'Invalid Password (Simulation: Enter anything)'**
  String get invalidPasswordSimulation;

  /// No description provided for @unlockDrive.
  ///
  /// In en, this message translates to:
  /// **'Unlock Drive'**
  String get unlockDrive;

  /// No description provided for @protectedFiles.
  ///
  /// In en, this message translates to:
  /// **'Protected Files:'**
  String get protectedFiles;

  /// No description provided for @lockDrive.
  ///
  /// In en, this message translates to:
  /// **'Lock Drive'**
  String get lockDrive;

  /// No description provided for @turnOffBitLocker.
  ///
  /// In en, this message translates to:
  /// **'Turn Off BitLocker (Decrypt)'**
  String get turnOffBitLocker;

  /// No description provided for @eduEncryptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get eduEncryptionTitle;

  /// No description provided for @eduEncryptionDesc.
  ///
  /// In en, this message translates to:
  /// **'The process of converting information into a secret code.'**
  String get eduEncryptionDesc;

  /// No description provided for @eduEncryptionContent.
  ///
  /// In en, this message translates to:
  /// **'# What is Encryption?\n\nEncryption is a method that makes data unreadable for anyone who doesn\'t have the decryption key (password or digital key).\n\n## Symmetric vs Asymmetric\n- **Symmetric (AES)**: The same key is used to encrypt and decrypt. Very fast, used for encrypting hard drives or password databases (like in this app).\n- **Asymmetric (RSA)**: A public key encrypts, a private key decrypts. Used for secure internet communications (HTTPS).\n\nIn VAULT, we use AES (Advanced Encryption Standard) to protect your passwords.'**
  String get eduEncryptionContent;

  /// No description provided for @eduHashTitle.
  ///
  /// In en, this message translates to:
  /// **'Hash'**
  String get eduHashTitle;

  /// No description provided for @eduHashDesc.
  ///
  /// In en, this message translates to:
  /// **'A unique digital fingerprint of a file or password.'**
  String get eduHashDesc;

  /// No description provided for @eduHashContent.
  ///
  /// In en, this message translates to:
  /// **'# Hashing\n\nUnlike encryption, hashing is irreversible. You cannot recover the original password from its hash.\n\n## What is it for?\nIt\'s ideal for storing passwords. When a user logs in, the system hashes the entered password and compares it with the stored hash. If they match, the password is correct.\n\n## SHA-256\nWe use SHA-256 in this app to verify your Master Password without ever storing it in plain text.'**
  String get eduHashContent;

  /// No description provided for @eduBruteForceTitle.
  ///
  /// In en, this message translates to:
  /// **'Brute Force Attack'**
  String get eduBruteForceTitle;

  /// No description provided for @eduBruteForceDesc.
  ///
  /// In en, this message translates to:
  /// **'Trying all possible combinations to find a password.'**
  String get eduBruteForceDesc;

  /// No description provided for @eduBruteForceContent.
  ///
  /// In en, this message translates to:
  /// **'# Brute Force Attack\n\nA hacking method that consists of testing all possible combinations (aaaa, aaab, aaac...) until finding the right one.\n\n## How to protect yourself?\n1. **Length**: The longer a password, the more combinations. An 8-character password can be cracked instantly. 12 characters or more is recommended.\n2. **Complexity**: Mixing uppercase, lowercase, numbers, and symbols greatly increases the number of possibilities.\n3. **Throttling**: Waiting a few seconds after a failed attempt to prevent rapid testing.'**
  String get eduBruteForceContent;

  /// No description provided for @eduGdprTitle.
  ///
  /// In en, this message translates to:
  /// **'GDPR'**
  String get eduGdprTitle;

  /// No description provided for @eduGdprDesc.
  ///
  /// In en, this message translates to:
  /// **'General Data Protection Regulation.'**
  String get eduGdprDesc;

  /// No description provided for @eduGdprContent.
  ///
  /// In en, this message translates to:
  /// **'# GDPR\n\nA European law that protects citizens\' personal data.\n\n## Key Principles:\n1. **Consent**: The user must clearly agree to the collection of their data.\n2. **Right to be forgotten**: You can request the deletion of your data.\n3. **Minimization**: A company should only collect what is strictly necessary (no \"just in case\" collection).\n4. **Security**: Companies must protect data (encryption, restricted access).\n\nThis app complies with GDPR by storing everything locally on your phone, without sending anything to external servers.'**
  String get eduGdprContent;

  /// No description provided for @eduBestPracticesTitle.
  ///
  /// In en, this message translates to:
  /// **'Best Practices'**
  String get eduBestPracticesTitle;

  /// No description provided for @eduBestPracticesDesc.
  ///
  /// In en, this message translates to:
  /// **'Tips to secure your digital life.'**
  String get eduBestPracticesDesc;

  /// No description provided for @eduBestPracticesContent.
  ///
  /// In en, this message translates to:
  /// **'# The 10 Commandments of Security\n\n1. Never reuse the same password.\n2. Use a password manager (like VAULT!).\n3. Enable two-factor authentication (2FA) wherever possible.\n4. Update your software regularly.\n5. Beware of unknown emails (Phishing).\n6. Lock your screen when you leave your workstation.\n7. Don\'t plug in USB drives found on the ground.\n8. Use an antivirus.\n9. Make regular backups.\n10. Never share your passwords.'**
  String get eduBestPracticesContent;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
