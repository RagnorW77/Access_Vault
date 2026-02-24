import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class EducationContent {
  final String title;
  final String description;
  final String fullContent;
  final IconData icon;
  final Color color;

  EducationContent({
    required this.title,
    required this.description,
    required this.fullContent,
    required this.icon,
    required this.color,
  });
}

class EducationData {
  static List<EducationContent> getLocalizedContents(AppLocalizations l10n) {
    return [
      EducationContent(
        title: l10n.eduEncryptionTitle,
        description: l10n.eduEncryptionDesc,
        fullContent: l10n.eduEncryptionContent,
        icon: Icons.lock_outline,
        color: Colors.blueAccent,
      ),
      EducationContent(
        title: l10n.eduHashTitle,
        description: l10n.eduHashDesc,
        fullContent: l10n.eduHashContent,
        icon: Icons.fingerprint,
        color: Colors.purpleAccent,
      ),
      EducationContent(
        title: l10n.eduBruteForceTitle,
        description: l10n.eduBruteForceDesc,
        fullContent: l10n.eduBruteForceContent,
        icon: Icons.bolt,
        color: Colors.orangeAccent,
      ),
      EducationContent(
        title: l10n.eduGdprTitle,
        description: l10n.eduGdprDesc,
        fullContent: l10n.eduGdprContent,
        icon: Icons.shield,
        color: Colors.green,
      ),
      EducationContent(
        title: l10n.eduBestPracticesTitle,
        description: l10n.eduBestPracticesDesc,
        fullContent: l10n.eduBestPracticesContent,
        icon: Icons.check_circle_outline,
        color: Colors.teal,
      ),
    ];
  }
}
