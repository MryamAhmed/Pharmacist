import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// White card that opens a WhatsApp chat with support.
class SupportView extends StatelessWidget {
  const SupportView({
    super.key,
    required this.whatsappNumber,
    required this.title,
    required this.heading,
    required this.description,
    required this.comingSoonLabel,
    required this.buttonLabel,
    required this.failureLabel,
  });

  /// Country code first, digits only, e.g. `201100000000`. Empty disables
  /// the button.
  final String whatsappNumber;
  final String title;
  final String heading;
  final String description;
  final String comingSoonLabel;
  final String buttonLabel;
  final String failureLabel;

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse('https://wa.me/$whatsappNumber'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      // Reported below.
    }
    if (!opened) {
      messenger.showSnackBar(SnackBar(content: Text(failureLabel)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasNumber = whatsappNumber.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(heading, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(description),
                const SizedBox(height: 16),
                Text(
                  hasNumber ? '+$whatsappNumber' : comingSoonLabel,
                  textAlign: TextAlign.center,
                  textDirection: hasNumber ? TextDirection.ltr : null,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: hasNumber ? () => _open(context) : null,
                  child: Text(buttonLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
