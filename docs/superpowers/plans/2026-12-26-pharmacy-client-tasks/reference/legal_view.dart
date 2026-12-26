import 'package:flutter/material.dart';

/// Read only screen for one legal document from `LegalContent`.
///
/// Shows Arabic when the app's locale is Arabic, English otherwise.
class LegalView extends StatelessWidget {
  const LegalView({
    super.key,
    required this.title,
    required this.englishContent,
    required this.arabicContent,
  });

  final String title;
  final String englishContent;
  final String arabicContent;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final content = isArabic ? arabicContent : englishContent;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final line in content.trim().split('\n'))
                _line(context, line),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(BuildContext context, String line) {
    if (line.isEmpty) return const SizedBox(height: 8);
    if (line.startsWith('## ')) {
      return Text(
        line.substring(3),
        style: Theme.of(context).textTheme.titleMedium,
      );
    }
    if (line.startsWith('• ')) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•'),
          const SizedBox(width: 8),
          Expanded(child: Text(line.substring(2))),
        ],
      );
    }
    return Text(line);
  }
}
