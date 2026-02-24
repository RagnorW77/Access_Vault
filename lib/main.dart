import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'config/theme.dart';
import 'providers/password_provider.dart';
import 'providers/file_vault_provider.dart';
import 'services/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/setup_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VaultApp());
}

class VaultApp extends StatelessWidget {
  const VaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProxyProvider<AuthService, PasswordProvider>(
          create: (context) => PasswordProvider(Provider.of<AuthService>(context, listen: false)),
          update: (context, auth, previous) => PasswordProvider(auth),
        ),
        ChangeNotifierProxyProvider<AuthService, FileVaultProvider>(
          create: (context) => FileVaultProvider(Provider.of<AuthService>(context, listen: false)),
          update: (context, auth, previous) => previous ?? FileVaultProvider(auth),
        ),
      ],
      child: MaterialApp(
        title: 'VAULT',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('fr'),
          Locale('de'),
          Locale('es'),
        ],
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  Future<bool>? _checkMasterPassword;

  @override
  void initState() {
    super.initState();
    _checkMasterPassword = Provider.of<AuthService>(context, listen: false).isMasterPasswordSet();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkMasterPassword,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/favicon-vault.png',
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 24),
                  const CircularProgressIndicator(),
                ],
              ),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data == true) {
          return const LoginScreen();
        } else {
          return const SetupScreen();
        }
      },
    );
  }
}
