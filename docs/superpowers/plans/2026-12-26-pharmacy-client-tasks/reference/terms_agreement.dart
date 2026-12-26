import 'package:flutter/material.dart';

/// Required "I agree to the Terms and Privacy Policy" row.
///
/// The parent keeps [value] and [showError]. On submit it sets
/// `showError = !value` and stops the sign up while [value] is false.
class TermsAgreement extends StatelessWidget {
  const TermsAgreement({
    super.key,
    required this.value,
    required this.showError,
    required this.onChanged,
    required this.onTapTerms,
    required this.onTapPrivacy,
    required this.agreeLabel,
    required this.termsLabel,
    required this.andLabel,
    required this.privacyLabel,
    required this.errorLabel,
  });

  final bool value;
  final bool showError;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTapTerms;
  final VoidCallback onTapPrivacy;
  final String agreeLabel;
  final String termsLabel;
  final String andLabel;
  final String privacyLabel;
  final String errorLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Checkbox(value: value, isError: showError, onChanged: onChanged),
            Expanded(
              child: Wrap(
                spacing: 4,
                children: [
                  Text(agreeLabel),
                  _link(termsLabel, onTapTerms, colors.primary),
                  Text(andLabel),
                  _link(privacyLabel, onTapPrivacy, colors.primary),
                ],
              ),
            ),
          ],
        ),
        if (showError) Text(errorLabel, style: TextStyle(color: colors.error)),
      ],
    );
  }

  Widget _link(String text, VoidCallback onTap, Color color) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(color: color, decoration: TextDecoration.underline),
      ),
    );
  }
}
