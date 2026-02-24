import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/app_localizations.dart';
import '../config/theme.dart';
import '../providers/password_provider.dart';
import '../providers/file_vault_provider.dart';
import '../services/auth_service.dart';
import 'password_list_screen.dart';
import 'file_vault_screen.dart';
import 'education_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const PasswordListScreen(),
    const FileVaultScreen(),
    const EducationScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PasswordProvider>(context, listen: false).loadPasswords();
      Provider.of<FileVaultProvider>(context, listen: false).loadVault();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentIndex == 0
              ? l10n.passwordVault
              : _currentIndex == 1
                  ? l10n.secureFileVault
                  : l10n.academy,
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsScreen(
                    authService: Provider.of<AuthService>(context, listen: false),
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<AuthService>(context, listen: false).logout();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          )
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: AppTheme.surfaceDark,
        indicatorColor: AppTheme.primaryColor.withValues(alpha: 0.2),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.lock_outline),
            selectedIcon: const Icon(Icons.lock, color: AppTheme.primaryColor),
            label: l10n.passwords,
          ),
          NavigationDestination(
            icon: const Icon(Icons.enhanced_encryption_outlined),
            selectedIcon: const Icon(Icons.enhanced_encryption, color: AppTheme.primaryColor),
            label: l10n.fileVault,
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school, color: AppTheme.primaryColor),
            label: l10n.learn,
          ),
        ],
      ),
    );
  }
}
