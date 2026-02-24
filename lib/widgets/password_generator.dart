import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/app_localizations.dart';
import '../config/theme.dart';

class PasswordGenerator extends StatefulWidget {
  final Function(String) onPasswordGenerated;

  const PasswordGenerator({super.key, required this.onPasswordGenerated});

  @override
  State<PasswordGenerator> createState() => _PasswordGeneratorState();
}

class _PasswordGeneratorState extends State<PasswordGenerator> {
  double _length = 16;
  bool _includeUppercase = true;
  bool _includeNumbers = true;
  bool _includeSymbols = true;
  String _generatedPassword = '';

  @override
  void initState() {
    super.initState();
    _generatePassword();
  }

  void _generatePassword() {
    const Lowercase = 'abcdefghijklmnopqrstuvwxyz';
    const Uppercase = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const Numbers = '0123456789';
    const Symbols = '!@#\$%^&*()_+-=[]{}|;:,.<>?';

    String chars = Lowercase;
    if (_includeUppercase) chars += Uppercase;
    if (_includeNumbers) chars += Numbers;
    if (_includeSymbols) chars += Symbols;

    final random = Random.secure();
    final password = List.generate(
      _length.toInt(),
      (index) => chars[random.nextInt(chars.length)],
    ).join();

    setState(() {
      _generatedPassword = password;
    });
    widget.onPasswordGenerated(password);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      color: AppTheme.surfaceDark,
      margin: const EdgeInsets.only(top: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppTheme.primaryColor.withValues(alpha: 0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.settings, size: 18, color: AppTheme.secondaryColor),
                const SizedBox(width: 8),
                Text(
                  l10n.passwordGenerator,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _generatedPassword,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.secondaryColor,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 20),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: _generatedPassword));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.copiedToClipboard)),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh, size: 20),
                    onPressed: _generatePassword,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('${l10n.length}: ${_length.toInt()}'),
            Slider(
              value: _length,
              min: 8,
              max: 32,
              divisions: 24,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) {
                setState(() => _length = value);
                _generatePassword();
              },
            ),
            CheckboxListTile(
              title: Text(l10n.uppercaseAZ),
              value: _includeUppercase,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) {
                setState(() => _includeUppercase = value!);
                _generatePassword();
              },
              dense: true,
            ),
            CheckboxListTile(
              title: Text(l10n.numbers09),
              value: _includeNumbers,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) {
                setState(() => _includeNumbers = value!);
                _generatePassword();
              },
              dense: true,
            ),
            CheckboxListTile(
              title: Text(l10n.symbols),
              value: _includeSymbols,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) {
                setState(() => _includeSymbols = value!);
                _generatePassword();
              },
              dense: true,
            ),
          ],
        ),
      ),
    );
  }
}
