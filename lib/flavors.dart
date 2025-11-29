enum AppFlavor {
  dev,
  prod,
}

class Flavor {
  static AppFlavor appFlavor = AppFlavor.dev;

  static String get baseUrl {
    switch (appFlavor) {
      case AppFlavor.dev:
        return 'https://dev.maqraa.sa';
      case AppFlavor.prod:
        return 'https://new.maqraa.sa';
    }
  }

  static String get flavorName {
    switch (appFlavor) {
      case AppFlavor.dev:
        return 'Emaqraa Teacher Dev';
      case AppFlavor.prod:
        return 'Emaqraa Teacher';
    }
  }
}
