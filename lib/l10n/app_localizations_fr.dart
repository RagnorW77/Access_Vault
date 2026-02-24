// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'VAULT';

  @override
  String get unlockVault => 'Déverrouiller VAULT';

  @override
  String get welcomeToVault => 'Bienvenue sur VAULT';

  @override
  String get createMasterPasswordSubtitle =>
      'Créez un mot de passe maître pour protéger vos données.';

  @override
  String get masterPassword => 'Mot de passe maître';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get createVault => 'Créer le coffre-fort';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get unlockWithBiometrics => 'Déverrouiller avec la biométrie';

  @override
  String get forgotPasswordResetApp => 'Mot de passe oublié ? Réinitialiser';

  @override
  String get incorrectPassword => 'Mot de passe incorrect';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get passwordVault => 'Coffre-fort de mots de passe';

  @override
  String get secureFileVault => 'Coffre-fort fichiers sécurisé';

  @override
  String get academy => 'Académie';

  @override
  String get passwords => 'Mots de passe';

  @override
  String get fileVault => 'Fichiers';

  @override
  String get learn => 'Apprendre';

  @override
  String get noPasswordsSaved => 'Aucun mot de passe enregistré.';

  @override
  String get addFirstPassword => 'Ajoutez votre premier mot de passe';

  @override
  String get passwordCopied => 'Mot de passe copié';

  @override
  String get addPassword => 'Ajouter un mot de passe';

  @override
  String get editPassword => 'Modifier le mot de passe';

  @override
  String get serviceName => 'Nom du service';

  @override
  String get serviceNameHint => 'ex. Google, Facebook';

  @override
  String get usernameEmail => 'Nom d\'utilisateur / Email';

  @override
  String get password => 'Mot de passe';

  @override
  String get pleaseEnterServiceName => 'Veuillez entrer un nom de service';

  @override
  String get pleaseEnterUsername => 'Veuillez entrer un nom d\'utilisateur';

  @override
  String get pleaseEnterPassword => 'Veuillez entrer un mot de passe';

  @override
  String get hideGenerator => 'Masquer le générateur';

  @override
  String get generateStrongPassword => 'Générer un mot de passe fort';

  @override
  String get save => 'Enregistrer';

  @override
  String get passwordGenerator => 'Générateur de mot de passe';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get length => 'Longueur';

  @override
  String get uppercaseAZ => 'Majuscules (A-Z)';

  @override
  String get numbers09 => 'Chiffres (0-9)';

  @override
  String get symbols => 'Symboles (!@#)';

  @override
  String get yourSecureVaultEmpty => 'Votre coffre-fort est vide';

  @override
  String get importFilesToEncrypt =>
      'Importez des fichiers pour les chiffrer avec AES-256';

  @override
  String get howItWorks => 'Comment ça marche';

  @override
  String get howItWorksContent =>
      '• Les fichiers sont chiffrés avec AES-256\n• Stockés en sécurité dans le sandbox de l\'app\n• Accessibles uniquement via ce coffre-fort\n• Déchiffrés temporairement pour la consultation';

  @override
  String get importFile => 'Importer un fichier';

  @override
  String get fileEncryptedAdded => 'Fichier chiffré et ajouté au coffre-fort !';

  @override
  String get failedToDecrypt => 'Échec du déchiffrement du fichier.';

  @override
  String get deleteEncryptedFile => 'Supprimer le fichier chiffré';

  @override
  String deleteFileConfirm(String fileName) {
    return 'Supprimer définitivement « $fileName » du coffre-fort ?';
  }

  @override
  String get encrypted => 'Chiffré';

  @override
  String get viewFile => 'Voir le fichier';

  @override
  String get delete => 'Supprimer';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get settings => 'Paramètres';

  @override
  String get security => 'SÉCURITÉ';

  @override
  String get biometricUnlock => 'Déverrouillage biométrique';

  @override
  String get biometricUseFingerprint =>
      'Utiliser FaceID ou l\'empreinte digitale';

  @override
  String get biometricNotAvailable => 'Non disponible sur cet appareil';

  @override
  String get biometricEnabled => 'Connexion biométrique activée !';

  @override
  String get biometricDisabled => 'Connexion biométrique désactivée.';

  @override
  String get incorrectPasswordShort => 'Mot de passe incorrect.';

  @override
  String get confirmMasterPassword => 'Confirmer le mot de passe maître';

  @override
  String get about => 'À PROPOS';

  @override
  String get version => 'Version 1.0.0';

  @override
  String get encryption => 'Chiffrement';

  @override
  String get encryptionType => 'AES-256 / SHA-256';

  @override
  String get storage => 'Stockage';

  @override
  String get storageType => '100% Local (Hors ligne)';

  @override
  String get resetApplication => 'Réinitialiser l\'application';

  @override
  String get resetWarning =>
      'Cela supprimera définitivement TOUTES vos données :\n\n• Tous les mots de passe enregistrés\n• Tous les fichiers chiffrés du coffre-fort\n• Le mot de passe maître\n• Les paramètres biométriques\n\nCette action est IRRÉVERSIBLE.';

  @override
  String get resetEverything => 'Tout réinitialiser';

  @override
  String get authenticateToAccess => 'Authentifiez-vous pour accéder à VAULT';

  @override
  String get driveEncryptedLocked => 'Disque chiffré et verrouillé';

  @override
  String get driveEncryptedUnlocked => 'Disque chiffré et déverrouillé';

  @override
  String get driveNotEncrypted => 'Disque non chiffré';

  @override
  String get localDataVolume => 'Volume de données local (C:)';

  @override
  String processing(int percent) {
    return '$percent% Traitement en cours...';
  }

  @override
  String get whyEncrypt => 'Pourquoi chiffrer ?';

  @override
  String get whyEncryptContent =>
      'Les données chiffrées ne peuvent pas être lues sans la bonne clé (mot de passe). Même si quelqu\'un vole votre appareil, vos données restent en sécurité.';

  @override
  String get turnOnBitLocker => 'Activer BitLocker';

  @override
  String get enterDrivePassword => 'Entrez le mot de passe du disque';

  @override
  String get invalidPasswordSimulation =>
      'Mot de passe invalide (Simulation : entrez n\'importe quoi)';

  @override
  String get unlockDrive => 'Déverrouiller le disque';

  @override
  String get protectedFiles => 'Fichiers protégés :';

  @override
  String get lockDrive => 'Verrouiller le disque';

  @override
  String get turnOffBitLocker => 'Désactiver BitLocker (Déchiffrer)';

  @override
  String get eduEncryptionTitle => 'Chiffrement (Encryption)';

  @override
  String get eduEncryptionDesc =>
      'Le processus de conversion de l\'information en un code secret.';

  @override
  String get eduEncryptionContent =>
      '# Qu\'est-ce que le chiffrement ?\n\nLe chiffrement est une méthode qui permet de rendre des données illisibles pour toute personne ne possédant pas la clé de déchiffrement (le mot de passe ou une clé numérique).\n\n## Symétrique vs Asymétrique\n- **Symétrique (AES)** : La même clé sert à chiffrer et déchiffrer. C\'est très rapide et utilisé pour chiffrer des disques durs ou des bases de données de mots de passe (comme dans cette application).\n- **Asymétrique (RSA)** : Une clé publique chiffre, une clé privée déchiffre. Utilisé pour les communications sécurisées sur Internet (HTTPS).\n\nDans VAULT, nous utilisons l\'AES (Advanced Encryption Standard) pour protéger vos mots de passe.';

  @override
  String get eduHashTitle => 'Hachage (Hash)';

  @override
  String get eduHashDesc =>
      'Une empreinte numérique unique d\'un fichier ou d\'un mot de passe.';

  @override
  String get eduHashContent =>
      '# Le Hachage\n\nContrairement au chiffrement, le hachage est irréversible. On ne peut pas retrouver le mot de passe original à partir de son hash.\n\n## À quoi ça sert ?\nC\'est idéal pour stocker les mots de passe. Lorsqu\'un utilisateur se connecte, le système hache le mot de passe saisi et le compare au hash stocké. S\'ils sont identiques, le mot de passe est bon.\n\n## SHA-256\nNous utilisons SHA-256 dans cette application pour vérifier votre Mot de Passe Maître sans jamais le stocker en clair.';

  @override
  String get eduBruteForceTitle => 'Attaque Brute Force';

  @override
  String get eduBruteForceDesc =>
      'Essayer toutes les combinaisons possibles pour trouver un mot de passe.';

  @override
  String get eduBruteForceContent =>
      '# Attaque par Force Brute\n\nUne méthode de piratage qui consiste à tester toutes les combinaisons possibles (aaaa, aaab, aaac...) jusqu\'à trouver la bonne.\n\n## Comment s\'en protéger ?\n1. **La longueur** : Plus un mot de passe est long, plus il y a de combinaisons. Un mot de passe de 8 caractères peut être craqué instantanément. 12 caractères ou plus est recommandé.\n2. **La complexité** : Mélanger majuscules, minuscules, chiffres et symboles augmente considérablement le nombre de possibilités.\n3. **Le ralentissement** : Attendre quelques secondes après un échec pour empêcher les tests rapides.';

  @override
  String get eduGdprTitle => 'RGPD';

  @override
  String get eduGdprDesc => 'Règlement Général sur la Protection des Données.';

  @override
  String get eduGdprContent =>
      '# Le RGPD\n\nC\'est une loi européenne qui protège les données personnelles des citoyens.\n\n## Principes clés :\n1. **Consentement** : L\'utilisateur doit accepter clairement la collecte de ses données.\n2. **Droit à l\'oubli** : Vous pouvez demander la suppression de vos données.\n3. **Minimisation** : Une entreprise ne doit collecter que ce qui est strictement nécessaire (pas de collecte « au cas où »).\n4. **Sécurité** : Les entreprises doivent protéger les données (chiffrement, accès restreint).\n\nCette application respecte le RGPD en stockant tout localement sur votre téléphone, sans aucun envoi vers des serveurs externes.';

  @override
  String get eduBestPracticesTitle => 'Bonnes Pratiques';

  @override
  String get eduBestPracticesDesc =>
      'Conseils pour sécuriser votre vie numérique.';

  @override
  String get eduBestPracticesContent =>
      '# Les 10 Commandements de la Sécurité\n\n1. Ne jamais réutiliser le même mot de passe.\n2. Utiliser un gestionnaire de mots de passe (comme VAULT !).\n3. Activer la double authentification (2FA) partout où c\'est possible.\n4. Mettre à jour ses logiciels régulièrement.\n5. Se méfier des emails inconnus (Phishing).\n6. Verrouiller son écran quand on quitte son poste.\n7. Ne pas brancher de clés USB trouvées par terre.\n8. Utiliser un antivirus.\n9. Faire des sauvegardes régulières.\n10. Ne jamais partager ses mots de passe.';
}
