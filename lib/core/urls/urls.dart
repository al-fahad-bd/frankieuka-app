class Urls{
  Urls._();

/// 5288coral@dollicons.com pass: 123456789
  static const String baseUrl = 'https://api.thelavishly.com/api/v1';

  /// end point
  static const String signUp = '/users/register';
  static const String login = '/auth/login';
  static const String verifyOtp = '/users/verify-otp';
  static const String services = '/services';
  static const String professionals = '/professionals';
  static const String verifiedProfessionals = '/professionals/verified';
  static const String updateProfile = '/users/profile';
  static const String uploadImage = '/images/single';

  /// get my profile
  static const String getProfile = '/users/profile';
  static const String getDashboard = '/professionals/dashboard/me';
}