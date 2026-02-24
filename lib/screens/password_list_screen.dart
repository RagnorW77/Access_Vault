import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/password_provider.dart';
import '../models/password_entry.dart';
import '../config/theme.dart';
import 'add_password_screen.dart';

class PasswordListScreen extends StatelessWidget {
  const PasswordListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Consumer<PasswordProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.passwords.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_outline, size: 64, color: AppTheme.secondaryColor),
                const SizedBox(height: 16),
                Text(
                  l10n.noPasswordsSaved,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddPasswordScreen()),
                    );
                  },
                  child: Text(l10n.addFirstPassword),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          body: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: provider.passwords.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final entry = provider.passwords[index];
              return _PasswordCard(entry: entry);
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddPasswordScreen()),
              );
            },
            backgroundColor: AppTheme.secondaryColor,
            child: const Icon(Icons.add, color: Colors.black),
          ),
        );
      },
    );
  }
}

class _PasswordCard extends StatefulWidget {
  final PasswordEntry entry;

  const _PasswordCard({required this.entry});

  @override
  State<_PasswordCard> createState() => _PasswordCardState();
}

class _PasswordCardState extends State<_PasswordCard> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      elevation: 0,
       shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.key, color: AppTheme.primaryColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.entry.serviceName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        widget.entry.username,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () {
                     Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddPasswordScreen(entry: widget.entry)),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: AppTheme.errorColor, size: 20),
                  onPressed: () {
                     Provider.of<PasswordProvider>(context, listen: false)
                        .deletePassword(widget.entry.id);
                  },
                ),
              ],
            ),
            const Divider(color: Colors.white10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _isObscured ? '••••••••••••' : widget.entry.password,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 16,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _isObscured ? Icons.visibility : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscured = !_isObscured;
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.copy, color: AppTheme.secondaryColor),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: widget.entry.password));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.passwordCopied)),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
