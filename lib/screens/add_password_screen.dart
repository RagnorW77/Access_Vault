import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import 'package:uuid/uuid.dart';
import '../models/password_entry.dart';
import '../providers/password_provider.dart';

import '../widgets/password_generator.dart';

class AddPasswordScreen extends StatefulWidget {
  final PasswordEntry? entry;

  const AddPasswordScreen({super.key, this.entry});

  @override
  State<AddPasswordScreen> createState() => _AddPasswordScreenState();
}

class _AddPasswordScreenState extends State<AddPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _serviceController;
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;
  bool _showGenerator = false;

  @override
  void initState() {
    super.initState();
    _serviceController = TextEditingController(text: widget.entry?.serviceName ?? '');
    _usernameController = TextEditingController(text: widget.entry?.username ?? '');
    _passwordController = TextEditingController(text: widget.entry?.password ?? '');
  }

  @override
  void dispose() {
    _serviceController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _savePassword() {
    if (_formKey.currentState!.validate()) {
      final entry = PasswordEntry(
        id: widget.entry?.id ?? const Uuid().v4(),
        serviceName: _serviceController.text,
        username: _usernameController.text,
        password: _passwordController.text,
        lastModified: DateTime.now(),
      );

      final provider = Provider.of<PasswordProvider>(context, listen: false);
      if (widget.entry == null) {
        provider.addPassword(entry);
      } else {
        provider.updatePassword(entry);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entry == null ? l10n.addPassword : l10n.editPassword),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _serviceController,
                decoration: InputDecoration(
                  labelText: l10n.serviceName,
                  prefixIcon: const Icon(Icons.web),
                  hintText: l10n.serviceNameHint,
                ),
                validator: (value) => value!.isEmpty ? l10n.pleaseEnterServiceName : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: l10n.usernameEmail,
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) => value!.isEmpty ? l10n.pleaseEnterUsername : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: l10n.password,
                  prefixIcon: const Icon(Icons.lock),
                ),
                validator: (value) => value!.isEmpty ? l10n.pleaseEnterPassword : null,
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _showGenerator = !_showGenerator;
                  });
                },
                icon: Icon(_showGenerator ? Icons.keyboard_arrow_up : Icons.auto_fix_high),
                label: Text(_showGenerator ? l10n.hideGenerator : l10n.generateStrongPassword),
              ),
              if (_showGenerator)
                PasswordGenerator(
                  onPasswordGenerated: (password) {
                    _passwordController.text = password;
                  },
                ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _savePassword,
                child: Text(l10n.save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
