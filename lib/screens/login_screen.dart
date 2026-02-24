import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../services/auth_service.dart';
import '../services/biometric_service.dart';
import '../services/secure_storage_service.dart';
import '../providers/file_vault_provider.dart';
import '../config/theme.dart';
import 'main_screen.dart';
import 'setup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _passwordController = TextEditingController();
  final BiometricService _bioService = BiometricService();
  bool _isLoading = false;
  String? _errorMessage;
  bool _biometricAvailable = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _checkBiometric();
  }

  Future<void> _checkBiometric() async {
    final enabled = await _bioService.isBiometricEnabled();
    final available = await _bioService.canCheckBiometrics();
    if (mounted) {
      setState(() {
        _biometricAvailable = enabled && available;
      });
      if (_biometricAvailable) {
        _loginWithBiometric();
      }
    }
  }

  void _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final success = await Provider.of<AuthService>(context, listen: false)
        .login(_passwordController.text);

    if (mounted) {
      if (success) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MainScreen()),
        );
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = AppLocalizations.of(context)!.incorrectPassword;
        });
      }
    }
  }

  Future<void> _loginWithBiometric() async {
    final authenticated = await _bioService.authenticate(
      localizedReason: AppLocalizations.of(context)!.authenticateToAccess,
    );
    if (authenticated) {
      final password = await _bioService.getBiometricPassword();
      if (password != null && mounted) {
        final success = await Provider.of<AuthService>(context, listen: false)
            .login(password);
        if (success && mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const MainScreen()),
          );
        }
      }
    }
  }

  Future<void> _resetApp() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: AppTheme.errorColor),
            const SizedBox(width: 8),
            Text(l10n.resetApplication),
          ],
        ),
        content: Text(l10n.resetWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorColor),
            child: Text(l10n.resetEverything),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isLoading = true);

      final storageService = SecureStorageService();
      await storageService.deleteAll();

      if (!mounted) return;
      try {
        final vaultProvider = Provider.of<FileVaultProvider>(context, listen: false);
        await vaultProvider.deleteAll();
      } catch (_) {}

      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const SetupScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                'assets/images/favicon-vault-2.png',
                width: 120,
                height: 120,
              ),
              const SizedBox(height: 24),
              Text(
                l10n.unlockVault,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: l10n.masterPassword,
                  prefixIcon: const Icon(Icons.vpn_key),
                  errorText: _errorMessage,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                  ),
                ),
                onSubmitted: (_) => _login(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _login,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(l10n.unlock),
              ),
              if (_biometricAvailable) ...[
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _isLoading ? null : _loginWithBiometric,
                  icon: const Icon(Icons.fingerprint, color: AppTheme.secondaryColor),
                  label: Text(l10n.unlockWithBiometrics),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.secondaryColor,
                    side: const BorderSide(color: AppTheme.secondaryColor),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
              const SizedBox(height: 32),
              TextButton(
                onPressed: _isLoading ? null : _resetApp,
                child: Text(
                  l10n.forgotPasswordResetApp,
                  style: const TextStyle(color: AppTheme.errorColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
