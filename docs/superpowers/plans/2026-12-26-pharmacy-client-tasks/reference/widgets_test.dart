import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'legal_content.dart';
import 'legal_view.dart';
import 'support_view.dart';
import 'terms_agreement.dart';

SupportView _support(String number) => SupportView(
  whatsappNumber: number,
  title: 'Support',
  heading: 'Contact us',
  description: 'Questions',
  comingSoonLabel: 'Coming soon',
  buttonLabel: 'Open chat',
  failureLabel: 'Failed',
);

void main() {
  testWidgets('the error shows only when asked, and links work', (t) async {
    var terms = 0;
    Widget build(bool showError) => MaterialApp(
      home: Scaffold(
        body: TermsAgreement(
          value: false,
          showError: showError,
          onChanged: (_) {},
          onTapTerms: () => terms++,
          onTapPrivacy: () {},
          agreeLabel: 'I agree to the',
          termsLabel: 'Terms',
          andLabel: 'and',
          privacyLabel: 'Privacy',
          errorLabel: 'Required',
        ),
      ),
    );

    await t.pumpWidget(build(false));
    expect(find.text('Required'), findsNothing);
    await t.tap(find.text('Terms'));
    expect(terms, 1);

    await t.pumpWidget(build(true));
    expect(find.text('Required'), findsOneWidget);
  });

  testWidgets('the legal screen shows its own document', (t) async {
    await t.pumpWidget(
      const MaterialApp(
        home: LegalView(
          title: 'Privacy',
          englishContent: LegalContent.privacyPolicyEn,
          arabicContent: LegalContent.privacyPolicyAr,
        ),
      ),
    );
    expect(find.text('1. Data We Collect'), findsOneWidget);
    expect(find.text('2. Purpose of the App'), findsNothing);
  });

  testWidgets('the support button needs a number', (t) async {
    FilledButton button() => t.widget(find.byType(FilledButton));

    await t.pumpWidget(MaterialApp(home: _support('')));
    expect(button().onPressed, isNull);

    await t.pumpWidget(MaterialApp(home: _support('201000000000')));
    expect(button().onPressed, isNotNull);
  });
}
