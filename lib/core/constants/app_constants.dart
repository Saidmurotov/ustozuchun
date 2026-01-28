/// App constants
class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.example.com';
  static const Duration apiTimeoutDuration = Duration(seconds: 30);
  static const String contentType = 'application/json';

  // Local Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String refreshTokenKey = 'refresh_token';
  static const String lastUpdatedKey = 'last_updated';

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 1);

  // App Configuration
  static const String appName = 'Aqlli Maktab';
  static const String appVersion = '1.0.0';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 20;

  // UI Configuration
  static const double defaultBorderRadius = 12.0;
  static const double largeBorderRadius = 16.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;

  // Animation Durations
  static const Duration shortDuration = Duration(milliseconds: 300);
  static const Duration mediumDuration = Duration(milliseconds: 500);
  static const Duration longDuration = Duration(milliseconds: 800);
}
