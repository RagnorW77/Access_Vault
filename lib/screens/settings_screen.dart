import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/app_localizations.dart';
import '../config/theme.dart';
import '../services/biometric_service.dart';
import '../services/auth_service.dart';


class SettingsScreen extends StatefulWidget {
  final AuthService authService;

  const SettingsScreen({super.key, required this.authService});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final BiometricService _bioService = BiometricService();
  bool _biometricEnabled = false;
  bool _biometricAvailable = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final available = await _bioService.canCheckBiometrics();
    final deviceSupported = await _bioService.isDeviceSupported();
    final enabled = await _bioService.isBiometricEnabled();

    if (mounted) {
      setState(() {
        _biometricAvailable = available && deviceSupported;
        _biometricEnabled = enabled;
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleBiometric(bool value) async {
    final l10n = AppLocalizations.of(context)!;
    if (value) {
      final authenticated = await _bioService.authenticate(
        localizedReason: l10n.authenticateToAccess,
      );
      if (authenticated) {
        if (!mounted) return;
        final password = await _showPasswordDialog();
        if (password != null && password.isNotEmpty) {
          final isValid = await widget.authService.login(password);
          if (isValid) {
            await _bioService.enableBiometric(password);
            if (mounted) {
              setState(() => _biometricEnabled = true);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.biometricEnabled)),
              );
            }
          } else {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.incorrectPasswordShort)),
              );
            }
          }
        }
      }
    } else {
      await _bioService.disableBiometric();
      if (mounted) {
        setState(() => _biometricEnabled = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.biometricDisabled)),
        );
      }
    }
  }

  Future<String?> _showPasswordDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmMasterPassword),
        content: TextField(
          controller: controller,
          obscureText: true,
          decoration: InputDecoration(
            labelText: l10n.masterPassword,
            prefixIcon: const Icon(Icons.vpn_key),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, null),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  l10n.security,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: AppTheme.primaryColor.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text(l10n.biometricUnlock, style: GoogleFonts.outfit()),
                        subtitle: Text(
                          _biometricAvailable
                              ? l10n.biometricUseFingerprint
                              : l10n.biometricNotAvailable,
                          style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textSecondary),
                        ),
                        secondary: const Icon(Icons.fingerprint, color: AppTheme.secondaryColor),
                        value: _biometricEnabled,
                        onChanged: _biometricAvailable ? _toggleBiometric : null,
                        activeThumbColor: AppTheme.primaryColor,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.about,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: AppTheme.primaryColor.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.info_outline, color: AppTheme.primaryColor),
                        title: Text('VAULT', style: GoogleFonts.outfit()),
                        subtitle: Text(l10n.version, style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textSecondary)),
                      ),
                      ListTile(
                        leading: const Icon(Icons.security, color: AppTheme.primaryColor),
                        title: Text(l10n.encryption, style: GoogleFonts.outfit()),
                        subtitle: Text(l10n.encryptionType, style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textSecondary)),
                      ),
                      ListTile(
                        leading: const Icon(Icons.storage, color: AppTheme.primaryColor),
                        title: Text(l10n.storage, style: GoogleFonts.outfit()),
                        subtitle: Text(l10n.storageType, style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textSecondary)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
