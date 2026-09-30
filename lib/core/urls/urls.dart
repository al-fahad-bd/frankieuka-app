class Urls {
  Urls._();

  /// pajobe7651@mediseat.com pass: 123456789 client,
  /// sipero4169@ebflyai.com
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
  static const String changePass = '/auth/change-password';
  static const String forgotPass = '/auth/forgot-password';
  static const String resetPass = '/auth/reset-password';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotverifyOtp = '/auth/verify-otp';
  static const String userUpdate = '/users/id';

  /// get my profile
  static const String getProfile = '/users/profile';
  static const String getDashboard = '/professionals/dashboard/me';
  static const String getEarnings = '/professionals/earnings';
  static const String getServices = '/services';
  static const String getfavourits = '/bookmarks';
  static const String getBooking = '/bookings';
  static const String notification = '/notifications';
  static const String myReviews = '/reviews';

  /// update requests
  static const String editService = '/services/id';
  static const String postService = '/services';
  static const String deleteService = '/services/id';
  static const String review = '/reviews';
  static const String reviewById = '/reviews/professional/id';
  static const String favourite = '/bookmarks/user-id';
  static const String deleteFavourite = '/bookmarks/user-id';
  static const String postBooking = '/bookings';
  static const String aecceptBooking = '/professionals/bookings/id/accept';
  static const String cancelBooking = '/professionals/bookings/id/decline';
  static const String completeBooking = '/professionals/bookings/id/complete';
  static const String startBooking = '/professionals/bookings/id/start';
  static const String singleNotificationRead = '/notifications/:id/read';
  static const String allNotificationRead = '/notifications/read-all';
  static const String unReadCountNotification = '/notifications/unread-count';

  /// payment requests
  static const String createPaymentCard =
      'https://api.stripe.com/v1/payment_methods';
  static const String savePaymentCard = '/payments/payment-methods';
  static const String withdraw = '/payouts/request';

  /// post api chat boot
  static const String chatBoot = 'http://206.162.244.134:8011/chat';
  static const String google = '/auth/google';
  static const String apple = '/auth/apple';
  static const String nearBy = '/professionals/nearby';

  /// Stripe Account
  static const String stripeConnect = '/connects/create';
  static const String stripeOnboarding = '/connects/onboard';
  static const String stripeLoginLink = '/connects/login-link';
  static const String createStripeAccount = '/connects/create/userID';
  static const String successStripeOnboarding = '/connects/onboard/userID';
  static const String deleteAccount = '/users/delete/userID';
}
