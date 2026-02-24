import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/app_localizations.dart';
import '../config/theme.dart';

// Simulated BitLocker state provider
class BitLockerProvider extends ChangeNotifier {
  bool _isEncrypted = false;
  bool _isLocked = true;
  double _processingProgress = 0.0;
  bool _isProcessing = false;

  bool get isEncrypted => _isEncrypted;
  bool get isLocked => _isLocked;
  bool get isProcessing => _isProcessing;
  double get processingProgress => _processingProgress;

  Future<void> enableEncryption() async {
    _isProcessing = true;
    _processingProgress = 0.0;
    notifyListeners();

    // Simulate encryption process
    for (int i = 0; i <= 100; i += 5) {
      await Future.delayed(const Duration(milliseconds: 100));
      _processingProgress = i / 100.0;
      notifyListeners();
    }

    _isEncrypted = true;
    _isLocked = false;
    _isProcessing = false;
    notifyListeners();
  }

  void disableEncryption() {
    _isEncrypted = false;
    _isLocked = false;
    notifyListeners();
  }

  bool unlockDrive(String password) {
    if (password.isNotEmpty) {
      _isLocked = false;
      notifyListeners();
      return true;
    }
    return false;
  }

  void lockDrive() {
    if (_isEncrypted) {
      _isLocked = true;
      notifyListeners();
    }
  }
}

class BitLockerScreen extends StatelessWidget {
  const BitLockerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ChangeNotifierProvider(
      create: (_) => BitLockerProvider(),
      child: Scaffold(
        appBar: AppBar(title: Text("VAULT (BitLocker Sim)", style: GoogleFonts.outfit())),
        body: Consumer<BitLockerProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Center(
                    child: Icon(
                      provider.isEncrypted
                          ? (provider.isLocked ? Icons.lock : Icons.lock_open)
                          : Icons.no_encryption_gmailerrorred,
                      size: 100,
                      color: provider.isEncrypted
                          ? (provider.isLocked ? AppTheme.errorColor : AppTheme.primaryColor)
                          : AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    provider.isEncrypted
                        ? (provider.isLocked ? l10n.driveEncryptedLocked : l10n.driveEncryptedUnlocked)
                        : l10n.driveNotEncrypted,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.localDataVolume, style: GoogleFonts.outfit(color: AppTheme.textSecondary)),
                  const SizedBox(height: 48),

                  if (provider.isProcessing) ...[
                    LinearProgressIndicator(value: provider.processingProgress),
                    const SizedBox(height: 16),
                    Text(l10n.processing((provider.processingProgress * 100).toInt())),
                  ] else if (!provider.isEncrypted) ...[
                    _buildFeatureInfo(context),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () => provider.enableEncryption(),
                      style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                      child: Text(l10n.turnOnBitLocker),
                    ),
                  ] else if (provider.isLocked) ...[
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: l10n.enterDrivePassword,
                        prefixIcon: const Icon(Icons.vpn_key),
                      ),
                      onSubmitted: (value) {
                         if (!provider.unlockDrive(value)) {
                           ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(content: Text(l10n.invalidPasswordSimulation)),
                           );
                         }
                      },
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => provider.unlockDrive("any"),
                      style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                      child: Text(l10n.unlockDrive),
                    ),
                  ] else ...[
                    _buildUnlockedState(context, provider),
                  ]
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFeatureInfo(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.security, color: AppTheme.primaryColor),
              const SizedBox(width: 8),
              Text(l10n.whyEncrypt, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.whyEncryptContent,
            style: GoogleFonts.outfit(color: AppTheme.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildUnlockedState(BuildContext context, BitLockerProvider provider) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.protectedFiles, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text("• Users/Data/Passwords.db (AES-256)"),
              const Text("• Users/Files/Vault/* (AES-256)"),
              const Text("• System/Config/Keys (SHA-256)"),
            ],
          ),
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => provider.lockDrive(),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            backgroundColor: AppTheme.secondaryColor,
            foregroundColor: Colors.black,
          ),
          child: Text(l10n.lockDrive),
        ),
        TextButton(
          onPressed: () => provider.disableEncryption(),
          child: Text(l10n.turnOffBitLocker),
        ),
      ],
    );
  }
}
