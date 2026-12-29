enum AppFlavor { dev, prod }

class Flavor {
  static AppFlavor appFlavor = AppFlavor.dev;

  /// One server for every flavor.
  static const String baseUrl = 'https://jobfindertest.runasp.net';

  static String get flavorName {
    switch (appFlavor) {
      case AppFlavor.dev:
        return 'MedAlly Dev';
      case AppFlavor.prod:
        return 'MedAlly';
    }
  }
}
