/// Data that must come from the client. Fill these in before releasing.
class ClientInfo {
  ClientInfo._();

  /// Shown at the top of the Terms and Conditions, e.g. `January 1, 2027`.
  static const String termsLastUpdated = 'December 26, 2026';

  /// Shown in the "Contact Information" section of the Terms.
  static const String officialEmail = 'medallymedally9@gmail.com';

  /// Support WhatsApp number with the country code, e.g. `201100000000`.
  /// The support button stays disabled while this is empty.
  static const String supportWhatsapp = '201064643302';
}
