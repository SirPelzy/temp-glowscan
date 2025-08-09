class ApiConstants {
  // Replace with your actual API base URL
  static const String baseUrl = 'https://glowscan.supabase.co';

  // Optional: endpoints
  static const String registerEndpoint = '/auth/register';
  static const String loginEndpoint = '/auth/login';
  static const String googleLoginEndpoint = '/auth/google';
}

class AppConstants {
  // General app constants
  static const int apiTimeoutMilliseconds = 15000;
  static const String appName = 'GlowScan';

  // Example: shared preferences keys or default values
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
}
