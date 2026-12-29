import '../../data/models/language_model.dart';

class AppConstants {
  const AppConstants._();

  //flavor
  static const String devFlavor = 'dev';

  // API Headers
  static const String acceptHeader = 'Accept';
  static const String contentTypeHeader = 'Content-Type';
  static const String contentTypeHeaderLowercase = 'content-type';
  static const String xRequestedWithHeader = 'X-Requested-With';
  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer ';
  static const String multipartFormData = 'multipart/form-data';
  static const String languageHeader = 'Accept-Language';

  // Error Messages
  static const String unauthorized = 'Unauthorized';
  static const String kMessage = 'message';
  static const String kStatus = 'status';
  static const String kData = "data";
  static const String kErrors = "errors";

  // Content Types
  static const String applicationJson = 'application/json';
  static const String xmlHttpRequest = 'XMLHttpRequest';

  // Timeouts
  static const int apiTimeoutSeconds = 30;
  static const int retryDelaySeconds = 10;

  //validation
  static const String mobile = "mobile";
  static const String email = "email";
  static const String password = "password";

  static const String arabicLanguageCode = "ar";
  static const String englishLanguageCode = "en";
  static const String arabicLanguageName = "العربية";
  static const String englishLanguageName = "English";

  static List<LanguageModel> languages = [
    LanguageModel(
      languageCode: arabicLanguageCode,
      languageName: arabicLanguageName,
    ),
    LanguageModel(
      languageCode: englishLanguageCode,
      languageName: englishLanguageName,
    ),
  ];

  static const String shimmerDefaultText = 'Default text';

  static const String reportPdfPathForAndroid = '/storage/emulated/0/Documents';
  static const List<String> allowedExtensionsForAttachment = <String>[
    'pdf',
    'doc',
    'docx',
    'png',
    'jpg',
    'jpeg',
    'heic',
    'heif',
    'gif',
  ];

  static const List<String> allowedExtensionsForAttachmentImages = <String>[
    'jpg',
    'jpeg',
    'png',
    'heic',
    'heif',
  ];
  static const List<String> allowedExtensionsForAttachmentVideos = <String>[
    'mp4',
    'mov',
    'avi',
    'mkv',
    'wmv',
    'flv',
    'webm',
  ];

  static const List<String> allowedExtensionsForAttachmentAudio = <String>[
    // Standard lowercase
    'mp3', 'wav', 'ogg', 'm4a', 'aac',
    // Uppercase variants
    'MP3', 'WAV', 'OGG', 'M4A', 'AAC',
    // Alternative extensions Android might use
    'm4b', 'm4p', // iTunes variants
  ];
  static const String htmlParagraphTag = 'p';
  static const Map<String, String> htmlParagraphInlineStyles = <String, String>{
    'display': 'inline',
    'margin': '0',
  };
  static const String emptyFieldPlaceholder = '__';
  static const String emptyNote = '----------------';
  static const String idNumberHint = '29001011234567';
  static const String phoneNumberHint = '010 00 000 000';
  static const String dateHint = '06 August 1992';
  static const String specificationHint = 'Clinical';
  static const String dateMonthHint = 'Jan 2015';
  static const String kmUnit = 'Km';
  static const String experience = 'y ex.';
  static const String salaryType = '/Hr';
  static const String experienceHint = '3';
  static List<String> availableLanguages = [
    "English",
    "Arabic",
    "French",
    "German",
    "Italian",
    "Spanish",
    "Turkish",
    "Russian",
    "Japanese",
    "Chinese",
    "Korean",
    "Hindi",
    "Indonesian",
  ];
}
