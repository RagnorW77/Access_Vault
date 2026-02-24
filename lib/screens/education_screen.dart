import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../l10n/app_localizations.dart';
import '../models/education_content.dart';
import '../config/theme.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final contents = EducationData.getLocalizedContents(l10n);
    
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: contents.length,
        itemBuilder: (context, index) {
          final item = contents[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(item.icon, size: 40, color: item.color),
              title: Text(item.title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text(item.description, style: GoogleFonts.outfit()),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showDetail(context, item),
            ),
          );
        },
      ),
    );
  }

  void _showDetail(BuildContext context, EducationContent content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.backgroundDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(content.icon, size: 48, color: content.color),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              const SizedBox(height: 16),
              MarkdownBody(
                data: content.fullContent,
                styleSheet: MarkdownStyleSheet(
                  h1: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  h2: GoogleFonts.outfit(color: AppTheme.secondaryColor, fontSize: 20, fontWeight: FontWeight.bold),
                  p: GoogleFonts.outfit(color: Colors.white70, fontSize: 16, height: 1.6),
                  listBullet: GoogleFonts.outfit(color: AppTheme.primaryColor),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}
