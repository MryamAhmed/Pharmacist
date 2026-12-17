enum AppFlavor { dev, prod }

class Flavor {
  static AppFlavor appFlavor = AppFlavor.dev;

  static String get baseUrl {
    switch (appFlavor) {
      case AppFlavor.dev:
        return 'https://jobfindertest.runasp.net';
      case AppFlavor.prod:
        return '';
    }
  }

  static String get flavorName {
    switch (appFlavor) {
      case AppFlavor.dev:
        return 'Job Finder Test Dev';
      case AppFlavor.prod:
        return 'Job Finder';
    }
  }
}
