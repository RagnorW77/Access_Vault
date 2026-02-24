// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'VAULT';

  @override
  String get unlockVault => 'Desbloquear VAULT';

  @override
  String get welcomeToVault => 'Bienvenido a VAULT';

  @override
  String get createMasterPasswordSubtitle =>
      'Crea una contraseña maestra para proteger tus datos.';

  @override
  String get masterPassword => 'Contraseña maestra';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get createVault => 'Crear bóveda';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockWithBiometrics => 'Desbloquear con biometría';

  @override
  String get forgotPasswordResetApp => '¿Olvidaste tu contraseña? Restablecer';

  @override
  String get incorrectPassword => 'Contraseña incorrecta';

  @override
  String get passwordMinLength =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get passwordVault => 'Bóveda de contraseñas';

  @override
  String get secureFileVault => 'Bóveda de archivos segura';

  @override
  String get academy => 'Academia';

  @override
  String get passwords => 'Contraseñas';

  @override
  String get fileVault => 'Archivos';

  @override
  String get learn => 'Aprender';

  @override
  String get noPasswordsSaved => 'Aún no hay contraseñas guardadas.';

  @override
  String get addFirstPassword => 'Añade tu primera contraseña';

  @override
  String get passwordCopied => 'Contraseña copiada';

  @override
  String get addPassword => 'Añadir contraseña';

  @override
  String get editPassword => 'Editar contraseña';

  @override
  String get serviceName => 'Nombre del servicio';

  @override
  String get serviceNameHint => 'ej. Google, Facebook';

  @override
  String get usernameEmail => 'Usuario / Email';

  @override
  String get password => 'Contraseña';

  @override
  String get pleaseEnterServiceName =>
      'Por favor ingrese un nombre de servicio';

  @override
  String get pleaseEnterUsername => 'Por favor ingrese un nombre de usuario';

  @override
  String get pleaseEnterPassword => 'Por favor ingrese una contraseña';

  @override
  String get hideGenerator => 'Ocultar generador';

  @override
  String get generateStrongPassword => 'Generar contraseña segura';

  @override
  String get save => 'Guardar';

  @override
  String get passwordGenerator => 'Generador de contraseñas';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get length => 'Longitud';

  @override
  String get uppercaseAZ => 'Mayúsculas (A-Z)';

  @override
  String get numbers09 => 'Números (0-9)';

  @override
  String get symbols => 'Símbolos (!@#)';

  @override
  String get yourSecureVaultEmpty => 'Tu bóveda segura está vacía';

  @override
  String get importFilesToEncrypt =>
      'Importa archivos para cifrarlos con AES-256';

  @override
  String get howItWorks => 'Cómo funciona';

  @override
  String get howItWorksContent =>
      '• Los archivos se cifran con AES-256\n• Se almacenan de forma segura en el sandbox de la app\n• Accesibles solo a través de esta bóveda\n• Se descifran temporalmente para su visualización';

  @override
  String get importFile => 'Importar archivo';

  @override
  String get fileEncryptedAdded => '¡Archivo cifrado y añadido a la bóveda!';

  @override
  String get failedToDecrypt => 'Error al descifrar el archivo.';

  @override
  String get deleteEncryptedFile => 'Eliminar archivo cifrado';

  @override
  String deleteFileConfirm(String fileName) {
    return '¿Eliminar permanentemente \"$fileName\" de la bóveda?';
  }

  @override
  String get encrypted => 'Cifrado';

  @override
  String get viewFile => 'Ver archivo';

  @override
  String get delete => 'Eliminar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get settings => 'Configuración';

  @override
  String get security => 'SEGURIDAD';

  @override
  String get biometricUnlock => 'Desbloqueo biométrico';

  @override
  String get biometricUseFingerprint => 'Usar FaceID o huella digital';

  @override
  String get biometricNotAvailable => 'No disponible en este dispositivo';

  @override
  String get biometricEnabled => '¡Inicio de sesión biométrico activado!';

  @override
  String get biometricDisabled => 'Inicio de sesión biométrico desactivado.';

  @override
  String get incorrectPasswordShort => 'Contraseña incorrecta.';

  @override
  String get confirmMasterPassword => 'Confirmar contraseña maestra';

  @override
  String get about => 'ACERCA DE';

  @override
  String get version => 'Versión 1.0.0';

  @override
  String get encryption => 'Cifrado';

  @override
  String get encryptionType => 'AES-256 / SHA-256';

  @override
  String get storage => 'Almacenamiento';

  @override
  String get storageType => '100% Local (Sin conexión)';

  @override
  String get resetApplication => 'Restablecer aplicación';

  @override
  String get resetWarning =>
      'Esto eliminará permanentemente TODOS tus datos:\n\n• Todas las contraseñas guardadas\n• Todos los archivos cifrados de la bóveda\n• Contraseña maestra\n• Configuración biométrica\n\nEsta acción NO se puede deshacer.';

  @override
  String get resetEverything => 'Restablecer todo';

  @override
  String get authenticateToAccess => 'Autentícate para acceder a VAULT';

  @override
  String get driveEncryptedLocked => 'Disco cifrado y bloqueado';

  @override
  String get driveEncryptedUnlocked => 'Disco cifrado y desbloqueado';

  @override
  String get driveNotEncrypted => 'Disco no cifrado';

  @override
  String get localDataVolume => 'Volumen de datos local (C:)';

  @override
  String processing(int percent) {
    return '$percent% Procesando...';
  }

  @override
  String get whyEncrypt => '¿Por qué cifrar?';

  @override
  String get whyEncryptContent =>
      'Los datos cifrados no se pueden leer sin la clave correcta (contraseña). Incluso si alguien roba tu dispositivo, tus datos permanecen seguros.';

  @override
  String get turnOnBitLocker => 'Activar BitLocker';

  @override
  String get enterDrivePassword => 'Ingrese la contraseña del disco';

  @override
  String get invalidPasswordSimulation =>
      'Contraseña inválida (Simulación: Ingrese cualquier cosa)';

  @override
  String get unlockDrive => 'Desbloquear disco';

  @override
  String get protectedFiles => 'Archivos protegidos:';

  @override
  String get lockDrive => 'Bloquear disco';

  @override
  String get turnOffBitLocker => 'Desactivar BitLocker (Descifrar)';

  @override
  String get eduEncryptionTitle => 'Cifrado';

  @override
  String get eduEncryptionDesc =>
      'El proceso de convertir información en un código secreto.';

  @override
  String get eduEncryptionContent =>
      '# ¿Qué es el cifrado?\n\nEl cifrado es un método que hace que los datos sean ilegibles para cualquier persona que no tenga la clave de descifrado (contraseña o clave digital).\n\n## Simétrico vs. Asimétrico\n- **Simétrico (AES)**: La misma clave se usa para cifrar y descifrar. Muy rápido, utilizado para cifrar discos duros o bases de datos de contraseñas (como en esta app).\n- **Asimétrico (RSA)**: Una clave pública cifra, una clave privada descifra. Utilizado para comunicaciones seguras en Internet (HTTPS).\n\nEn VAULT, usamos AES (Advanced Encryption Standard) para proteger tus contraseñas.';

  @override
  String get eduHashTitle => 'Hash';

  @override
  String get eduHashDesc =>
      'Una huella digital única de un archivo o contraseña.';

  @override
  String get eduHashContent =>
      '# Hashing\n\nA diferencia del cifrado, el hashing es irreversible. No se puede recuperar la contraseña original de su hash.\n\n## ¿Para qué sirve?\nEs ideal para almacenar contraseñas. Cuando un usuario inicia sesión, el sistema aplica hash a la contraseña ingresada y la compara con el hash almacenado. Si coinciden, la contraseña es correcta.\n\n## SHA-256\nUsamos SHA-256 en esta app para verificar tu contraseña maestra sin almacenarla nunca en texto plano.';

  @override
  String get eduBruteForceTitle => 'Ataque de fuerza bruta';

  @override
  String get eduBruteForceDesc =>
      'Probar todas las combinaciones posibles para encontrar una contraseña.';

  @override
  String get eduBruteForceContent =>
      '# Ataque de Fuerza Bruta\n\nUn método de hackeo que consiste en probar todas las combinaciones posibles (aaaa, aaab, aaac...) hasta encontrar la correcta.\n\n## ¿Cómo protegerse?\n1. **Longitud**: Cuanto más larga sea una contraseña, más combinaciones. Una contraseña de 8 caracteres puede ser descifrada instantáneamente. Se recomiendan 12 caracteres o más.\n2. **Complejidad**: Mezclar mayúsculas, minúsculas, números y símbolos aumenta enormemente el número de posibilidades.\n3. **Limitación**: Esperar unos segundos después de un intento fallido para evitar pruebas rápidas.';

  @override
  String get eduGdprTitle => 'RGPD';

  @override
  String get eduGdprDesc => 'Reglamento General de Protección de Datos.';

  @override
  String get eduGdprContent =>
      '# RGPD\n\nUna ley europea que protege los datos personales de los ciudadanos.\n\n## Principios clave:\n1. **Consentimiento**: El usuario debe aceptar claramente la recopilación de sus datos.\n2. **Derecho al olvido**: Puedes solicitar la eliminación de tus datos.\n3. **Minimización**: Una empresa solo debe recopilar lo estrictamente necesario (sin recopilación \"por si acaso\").\n4. **Seguridad**: Las empresas deben proteger los datos (cifrado, acceso restringido).\n\nEsta aplicación cumple con el RGPD al almacenar todo localmente en tu teléfono, sin enviar nada a servidores externos.';

  @override
  String get eduBestPracticesTitle => 'Buenas prácticas';

  @override
  String get eduBestPracticesDesc => 'Consejos para asegurar tu vida digital.';

  @override
  String get eduBestPracticesContent =>
      '# Los 10 Mandamientos de la Seguridad\n\n1. Nunca reutilices la misma contraseña.\n2. Usa un gestor de contraseñas (¡como VAULT!).\n3. Activa la autenticación de dos factores (2FA) donde sea posible.\n4. Actualiza tu software regularmente.\n5. Desconfía de correos desconocidos (Phishing).\n6. Bloquea tu pantalla cuando dejes tu puesto de trabajo.\n7. No conectes memorias USB encontradas en el suelo.\n8. Usa un antivirus.\n9. Haz copias de seguridad regularmente.\n10. Nunca compartas tus contraseñas.';
}
