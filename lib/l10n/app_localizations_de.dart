// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'VAULT';

  @override
  String get unlockVault => 'VAULT entsperren';

  @override
  String get welcomeToVault => 'Willkommen bei VAULT';

  @override
  String get createMasterPasswordSubtitle =>
      'Erstellen Sie ein Master-Passwort zum Schutz Ihrer Daten.';

  @override
  String get masterPassword => 'Master-Passwort';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get createVault => 'Tresor erstellen';

  @override
  String get unlock => 'Entsperren';

  @override
  String get unlockWithBiometrics => 'Mit Biometrie entsperren';

  @override
  String get forgotPasswordResetApp => 'Passwort vergessen? App zurücksetzen';

  @override
  String get incorrectPassword => 'Falsches Passwort';

  @override
  String get passwordMinLength =>
      'Das Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get passwordsDoNotMatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get passwordVault => 'Passwort-Tresor';

  @override
  String get secureFileVault => 'Sicherer Datei-Tresor';

  @override
  String get academy => 'Akademie';

  @override
  String get passwords => 'Passwörter';

  @override
  String get fileVault => 'Dateien';

  @override
  String get learn => 'Lernen';

  @override
  String get noPasswordsSaved => 'Noch keine Passwörter gespeichert.';

  @override
  String get addFirstPassword => 'Fügen Sie Ihr erstes Passwort hinzu';

  @override
  String get passwordCopied => 'Passwort kopiert';

  @override
  String get addPassword => 'Passwort hinzufügen';

  @override
  String get editPassword => 'Passwort bearbeiten';

  @override
  String get serviceName => 'Dienstname';

  @override
  String get serviceNameHint => 'z.B. Google, Facebook';

  @override
  String get usernameEmail => 'Benutzername / E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get pleaseEnterServiceName => 'Bitte geben Sie einen Dienstnamen ein';

  @override
  String get pleaseEnterUsername => 'Bitte geben Sie einen Benutzernamen ein';

  @override
  String get pleaseEnterPassword => 'Bitte geben Sie ein Passwort ein';

  @override
  String get hideGenerator => 'Generator ausblenden';

  @override
  String get generateStrongPassword => 'Starkes Passwort generieren';

  @override
  String get save => 'Speichern';

  @override
  String get passwordGenerator => 'Passwort-Generator';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get length => 'Länge';

  @override
  String get uppercaseAZ => 'Großbuchstaben (A-Z)';

  @override
  String get numbers09 => 'Zahlen (0-9)';

  @override
  String get symbols => 'Symbole (!@#)';

  @override
  String get yourSecureVaultEmpty => 'Ihr sicherer Tresor ist leer';

  @override
  String get importFilesToEncrypt =>
      'Importieren Sie Dateien, um sie mit AES-256 zu verschlüsseln';

  @override
  String get howItWorks => 'So funktioniert es';

  @override
  String get howItWorksContent =>
      '• Dateien werden mit AES-256 verschlüsselt\n• Sicher in der App-Sandbox gespeichert\n• Nur über diesen Tresor zugänglich\n• Temporär zum Anzeigen entschlüsselt';

  @override
  String get importFile => 'Datei importieren';

  @override
  String get fileEncryptedAdded =>
      'Datei verschlüsselt und zum Tresor hinzugefügt!';

  @override
  String get failedToDecrypt => 'Entschlüsselung fehlgeschlagen.';

  @override
  String get deleteEncryptedFile => 'Verschlüsselte Datei löschen';

  @override
  String deleteFileConfirm(String fileName) {
    return '$fileName dauerhaft aus dem Tresor löschen?';
  }

  @override
  String get encrypted => 'Verschlüsselt';

  @override
  String get viewFile => 'Datei anzeigen';

  @override
  String get delete => 'Löschen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get security => 'SICHERHEIT';

  @override
  String get biometricUnlock => 'Biometrische Entsperrung';

  @override
  String get biometricUseFingerprint => 'FaceID oder Fingerabdruck verwenden';

  @override
  String get biometricNotAvailable => 'Auf diesem Gerät nicht verfügbar';

  @override
  String get biometricEnabled => 'Biometrische Anmeldung aktiviert!';

  @override
  String get biometricDisabled => 'Biometrische Anmeldung deaktiviert.';

  @override
  String get incorrectPasswordShort => 'Falsches Passwort.';

  @override
  String get confirmMasterPassword => 'Master-Passwort bestätigen';

  @override
  String get about => 'ÜBER';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get encryption => 'Verschlüsselung';

  @override
  String get encryptionType => 'AES-256 / SHA-256';

  @override
  String get storage => 'Speicher';

  @override
  String get storageType => '100% Lokal (Offline)';

  @override
  String get resetApplication => 'App zurücksetzen';

  @override
  String get resetWarning =>
      'Dies wird ALLE Ihre Daten dauerhaft löschen:\n\n• Alle gespeicherten Passwörter\n• Alle verschlüsselten Dateien im Tresor\n• Master-Passwort\n• Biometrische Einstellungen\n\nDiese Aktion kann NICHT rückgängig gemacht werden.';

  @override
  String get resetEverything => 'Alles zurücksetzen';

  @override
  String get authenticateToAccess =>
      'Authentifizieren Sie sich für den Zugriff auf VAULT';

  @override
  String get driveEncryptedLocked => 'Laufwerk verschlüsselt und gesperrt';

  @override
  String get driveEncryptedUnlocked => 'Laufwerk verschlüsselt und entsperrt';

  @override
  String get driveNotEncrypted => 'Laufwerk nicht verschlüsselt';

  @override
  String get localDataVolume => 'Lokales Datenvolumen (C:)';

  @override
  String processing(int percent) {
    return '$percent% Wird verarbeitet...';
  }

  @override
  String get whyEncrypt => 'Warum verschlüsseln?';

  @override
  String get whyEncryptContent =>
      'Verschlüsselte Daten können ohne den richtigen Schlüssel (Passwort) nicht gelesen werden. Selbst wenn jemand Ihr Gerät stiehlt, bleiben Ihre Daten sicher.';

  @override
  String get turnOnBitLocker => 'BitLocker aktivieren';

  @override
  String get enterDrivePassword => 'Laufwerk-Passwort eingeben';

  @override
  String get invalidPasswordSimulation =>
      'Ungültiges Passwort (Simulation: Geben Sie irgendetwas ein)';

  @override
  String get unlockDrive => 'Laufwerk entsperren';

  @override
  String get protectedFiles => 'Geschützte Dateien:';

  @override
  String get lockDrive => 'Laufwerk sperren';

  @override
  String get turnOffBitLocker => 'BitLocker deaktivieren (Entschlüsseln)';

  @override
  String get eduEncryptionTitle => 'Verschlüsselung';

  @override
  String get eduEncryptionDesc =>
      'Der Prozess der Umwandlung von Informationen in einen Geheimcode.';

  @override
  String get eduEncryptionContent =>
      '# Was ist Verschlüsselung?\n\nVerschlüsselung ist eine Methode, die Daten für jeden unlesbar macht, der nicht über den Entschlüsselungsschlüssel (Passwort oder digitaler Schlüssel) verfügt.\n\n## Symmetrisch vs. Asymmetrisch\n- **Symmetrisch (AES)**: Derselbe Schlüssel wird zum Ver- und Entschlüsseln verwendet. Sehr schnell, wird zur Verschlüsselung von Festplatten oder Passwortdatenbanken verwendet (wie in dieser App).\n- **Asymmetrisch (RSA)**: Ein öffentlicher Schlüssel verschlüsselt, ein privater Schlüssel entschlüsselt. Wird für sichere Internetkommunikation verwendet (HTTPS).\n\nIn VAULT verwenden wir AES (Advanced Encryption Standard) zum Schutz Ihrer Passwörter.';

  @override
  String get eduHashTitle => 'Hash';

  @override
  String get eduHashDesc =>
      'Ein einzigartiger digitaler Fingerabdruck einer Datei oder eines Passworts.';

  @override
  String get eduHashContent =>
      '# Hashing\n\nIm Gegensatz zur Verschlüsselung ist Hashing irreversibel. Man kann das ursprüngliche Passwort nicht aus seinem Hash wiederherstellen.\n\n## Wozu dient es?\nIdeal zum Speichern von Passwörtern. Wenn sich ein Benutzer anmeldet, hasht das System das eingegebene Passwort und vergleicht es mit dem gespeicherten Hash. Stimmen sie überein, ist das Passwort korrekt.\n\n## SHA-256\nWir verwenden SHA-256 in dieser App, um Ihr Master-Passwort zu verifizieren, ohne es jemals im Klartext zu speichern.';

  @override
  String get eduBruteForceTitle => 'Brute-Force-Angriff';

  @override
  String get eduBruteForceDesc =>
      'Alle möglichen Kombinationen ausprobieren, um ein Passwort zu finden.';

  @override
  String get eduBruteForceContent =>
      '# Brute-Force-Angriff\n\nEine Hacking-Methode, bei der alle möglichen Kombinationen (aaaa, aaab, aaac...) getestet werden, bis die richtige gefunden wird.\n\n## Wie schützt man sich?\n1. **Länge**: Je länger ein Passwort, desto mehr Kombinationen. Ein 8-Zeichen-Passwort kann sofort geknackt werden. 12 Zeichen oder mehr wird empfohlen.\n2. **Komplexität**: Die Mischung aus Groß- und Kleinbuchstaben, Zahlen und Symbolen erhöht die Anzahl der Möglichkeiten erheblich.\n3. **Drosselung**: Nach einem fehlgeschlagenen Versuch einige Sekunden warten, um schnelles Testen zu verhindern.';

  @override
  String get eduGdprTitle => 'DSGVO';

  @override
  String get eduGdprDesc => 'Datenschutz-Grundverordnung.';

  @override
  String get eduGdprContent =>
      '# DSGVO\n\nEin europäisches Gesetz zum Schutz personenbezogener Daten der Bürger.\n\n## Grundprinzipien:\n1. **Einwilligung**: Der Nutzer muss der Datenerhebung klar zustimmen.\n2. **Recht auf Vergessenwerden**: Sie können die Löschung Ihrer Daten verlangen.\n3. **Datenminimierung**: Ein Unternehmen darf nur das unbedingt Notwendige erheben.\n4. **Sicherheit**: Unternehmen müssen Daten schützen (Verschlüsselung, eingeschränkter Zugriff).\n\nDiese App erfüllt die DSGVO, indem alles lokal auf Ihrem Telefon gespeichert wird, ohne Daten an externe Server zu senden.';

  @override
  String get eduBestPracticesTitle => 'Bewährte Methoden';

  @override
  String get eduBestPracticesDesc =>
      'Tipps zur Sicherung Ihres digitalen Lebens.';

  @override
  String get eduBestPracticesContent =>
      '# Die 10 Gebote der Sicherheit\n\n1. Verwenden Sie niemals dasselbe Passwort zweimal.\n2. Verwenden Sie einen Passwort-Manager (wie VAULT!).\n3. Aktivieren Sie die Zwei-Faktor-Authentifizierung (2FA), wo immer möglich.\n4. Aktualisieren Sie Ihre Software regelmäßig.\n5. Vorsicht vor unbekannten E-Mails (Phishing).\n6. Sperren Sie Ihren Bildschirm, wenn Sie Ihren Arbeitsplatz verlassen.\n7. Stecken Sie keine gefundenen USB-Sticks ein.\n8. Verwenden Sie ein Antivirenprogramm.\n9. Erstellen Sie regelmäßige Backups.\n10. Teilen Sie niemals Ihre Passwörter.';
}
