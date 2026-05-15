import 'package:frankieuka/app/modules/Professionals/update_profile/screen/update_profile.dart';
import 'package:get/get.dart';

import '../modules/profile_setup/views/professional/expertise.dart';
import '../modules/profile_setup/views/professional/upload_certificate_portfolio_view.dart';
import '../modules/profile_setup/views/professional/working_time_days_view.dart';

import '../modules/ChatWithProf/bindings/chat_with_prof_binding.dart';
import '../modules/ChatWithProf/views/chat_with_prof_view.dart';
import '../modules/Professionals/ProfilePro/bindings/profile_pro_binding.dart';
import '../modules/Professionals/ProfilePro/views/profile_pro_view.dart';
import '../modules/Professionals/bookingInfo/bindings/booking_info_binding.dart';
import '../modules/Professionals/bookingInfo/views/booking_info_view.dart';
import '../modules/Professionals/earningScreen/bindings/earning_screen_binding.dart';
import '../modules/Professionals/earningScreen/views/earning_screen_view.dart';
import '../modules/Professionals/homeScreen/bindings/home_screen_binding.dart';
import '../modules/Professionals/homeScreen/views/home_screen_view.dart';
import '../modules/Professionals/service/bindings/service_binding.dart';
import '../modules/Professionals/service/views/service_view.dart';
import '../modules/Professionals/setting/bindings/setting_binding.dart';
import '../modules/Professionals/setting/views/setting_view.dart';
import '../modules/Professionals/my_reviews/bindings/my_reviews_binding.dart';
import '../modules/Professionals/my_reviews/views/my_reviews_view.dart';
import '../modules/add_payment_method/bindings/add_payment_method_binding.dart';
import '../modules/add_payment_method/views/add_payment_method_view.dart';
import '../modules/auth/change_password/bindings/change_password_binding.dart';
import '../modules/auth/change_password/views/change_password_view.dart';
import '../modules/auth/forgot_password/bindings/forgot_password_binding.dart';
import '../modules/auth/forgot_password/views/forgot_password_view.dart';
import '../modules/auth/sign_in/bindings/sign_in_binding.dart';
import '../modules/auth/sign_in/views/sign_in_view.dart';
import '../modules/auth/sign_up/bindings/sign_up_binding.dart';
import '../modules/auth/sign_up/views/pages/email_verification_view.dart';
import '../modules/auth/sign_up/views/sign_up_view.dart';
import '../modules/client/Booking_Invoice/views/booking_invoice_view.dart';
import '../modules/client/Chatbot/bindings/chatbot_binding.dart';
import '../modules/client/Chatbot/views/chatbot_view.dart';
import '../modules/client/artist_details/bindings/artist_details_binding.dart';
import '../modules/client/artist_details/views/artist_details_view.dart';
import '../modules/client/card_add/bindings/card_add_binding.dart';
import '../modules/client/card_add/views/card_add_view.dart';
import '../modules/client/category/bindings/category_binding.dart';
import '../modules/client/category/views/category_view.dart';
import '../modules/client/filter/bindings/filter_binding.dart';
import '../modules/client/filter/views/filter_view.dart';
import '../modules/client/home/views/home_view.dart';
import '../modules/client/near_by/bindings/near_by_binding.dart';
import '../modules/client/near_by/views/near_by_view.dart';
import '../modules/client/payment/bindings/payment_binding.dart';
import '../modules/client/payment/views/peyment_view.dart';
import '../modules/client/profile/bindings/profile_binding.dart';
import '../modules/client/profile/views/edit_profile.dart';
import '../modules/client/profile/views/profile_view.dart';
import '../modules/client/see_all_views/bindings/see_all_views_binding.dart';
import '../modules/client/see_all_views/views/see_all_views_view.dart';
import '../modules/enable_location/bindings/enable_location_binding.dart';
import '../modules/enable_location/views/enable_location_view.dart';
import '../modules/favourite_list/views/friend_list.dart';
import '../modules/notification/bindings/notification_binding.dart';
import '../modules/notification/views/notification_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/parent_screen/bindings/parent_screen_binding.dart';
import '../modules/parent_screen/views/parent_screen_view.dart';
import '../modules/profile_setup/bindings/profile_setup_binding.dart';
import '../modules/profile_setup/views/profile_setup_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

import '../modules/Professionals/stripe_screen/bindings/stripe_binding.dart';
import '../modules/Professionals/stripe_screen/views/stripe_view.dart';
import '../modules/Professionals/stripe_screen/views/stripe_webview_view.dart';

// ignore_for_file: constant_identifier_names

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      // binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_IN,
      page: () => const SignInView(),
      binding: SignInBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.EMAIL_VARIFICATION,
      page: () => const EmailVerificationView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_SETUP,
      page: () => ProfileSetupView(),
      binding: ProfileSetupBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.ENABLE_LOCATION,
      page: () => const EnableLocationView(),
      binding: EnableLocationBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_METHOD,
      page: () => const AddPaymentMethodView(),
      binding: AddPaymentMethodBinding(),
    ),
    GetPage(
      name: _Paths.CATEGORY,
      page: () => const CategoryView(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: _Paths.ARTIST_DETAILS,
      page: () => const ArtistDetailsView(),
      binding: ArtistDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE,
      page: () => const EditProfile(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.FRIEND_LIST,
      page: () => FriendList(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.CHATBOT,
      page: () => const ChatbotView(),
      binding: ChatbotBinding(),
    ),
    GetPage(
      name: _Paths.BOOKING_INVOICE,
      page: () => const BookingInvoiceView(),
      // binding: BookingInvoiceBinding()
    ),
    GetPage(
      name: _Paths.CHAT_WITH_PROF,
      page: () => const ChatWithProfView(),
      binding: ChatWithProfBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_SCREEN,
      page: () => const ParentScreenView(),
      binding: ParentScreenBinding(),
    ),
    GetPage(
      name: _Paths.NEAR_BY,
      page: () => NearByView(),
      binding: NearByBinding(),
    ),
    GetPage(
      name: _Paths.FILTER,
      page: () => const FilterView(),
      binding: FilterBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: _Paths.PEYMENT,
      page: () => const PaymentView(),
      binding: PaymentBinding(),
    ),
    GetPage(
      name: _Paths.SERVICE,
      page: () => const ServiceView(),
      binding: ServiceBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () => const HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.BOOKING_INFO,
      page: () => BookingInfoView(),
      binding: BookingInfoBinding(),
    ),
    GetPage(
      name: _Paths.EARNING_SCREEN,
      page: () => EarningScreenView(),
      binding: EarningScreenBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_PRO,
      page: () => ProfileProView(),
      binding: ProfileProBinding(),
    ),

    GetPage(
      name: _Paths.SETTING,
      page: () => const SettingView(),
      binding: SettingBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: _Paths.SEE_ALL_VIEWS,
      page: () => const SeeAllViewsView(),
      binding: SeeAllViewsBinding(),
    ),
    GetPage(
      name: _Paths.CARD_ADD,
      page: () => const CardAddView(),
      binding: CardAddBinding(),
    ),
    GetPage(
      name: _Paths.EXPERTISE,
      page: () => const ExpertiseView(),
      binding: ProfileSetupBinding(),
    ),
    GetPage(
      name: _Paths.WORKING_TIME,
      page: () => const WorkingTimeDaysView(),
      binding: ProfileSetupBinding(),
    ),
    GetPage(
      name: _Paths.UPLOAD_PORTFOLIO,
      page: () => const UploadCertificatePortfolioView(),
      binding: ProfileSetupBinding(),
    ),
    GetPage(name: _Paths.UPDATE_PROFILE, page: () => UpdateProfile()),
    GetPage(
      name: _Paths.MY_REVIEWS,
      page: () => const MyReviewsView(),
      binding: MyReviewsBinding(),
    ),
    GetPage(
      name: _Paths.STRIPE_ACCOUNT,
      page: () => const StripeView(),
      binding: StripeBinding(),
    ),
    GetPage(
      name: _Paths.STRIPE_WEBVIEW,
      page: () => const StripeWebView(),
      binding: StripeBinding(),
    ),
  ];
}
