import 'package:bakhtartravel/features/profile/pages/language_settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// ── صفحاتی که واقعاً ساختیم ──
import '../../features/splash/splash_page.dart';
import '../../features/auth/pages/language_selection_page.dart';
import '../../features/auth/pages/login_page.dart';
import '../../features/auth/pages/register_page.dart';
import '../../features/auth/pages/otp_page.dart';
import '../../features/auth/pages/forgot_password_page.dart';
import '../../features/home/home_page.dart';
import '../../features/flights/pages/flight_search_page.dart';
import '../../features/flights/pages/flight_results_page.dart';
import '../../features/flights/pages/flight_details_page.dart';
import '../../features/flights/pages/passenger_info_page.dart';
import '../../features/flights/pages/seat_selection_page.dart';
import '../../features/flights/pages/payment_page.dart';
import '../../features/bookings/pages/booking_success_page.dart';
import '../../features/hotels/pages/hotel_search_page.dart';
import '../../features/hotels/pages/hotel_results_page.dart';
import '../../features/hotels/pages/hotel_details_page.dart';
import '../../features/hotels/pages/room_selection_page.dart';
import '../../features/hotels/pages/hotel_checkout_page.dart';
import '../../features/tours/pages/tour_details_page.dart';
import '../../features/tours/pages/tours_list_page.dart';
import '../../features/tours/pages/tour_booking_page.dart';
import '../../features/visa/pages/visa_services_page.dart';
import '../../features/visa/pages/visa_application_page.dart';
import '../../features/transfer/pages/airport_transfer_page.dart';
import '../../features/transfer/pages/transfer_booking_page.dart';
import '../../features/bookings/pages/my_bookings_page.dart';
import '../../features/bookings/pages/booking_details_page.dart';
import '../../features/profile/pages/favorites_page.dart';
import '../../features/profile/pages/personal_information_page.dart';
import '../../features/profile/pages/edit_personal_info_page.dart';
import '../../features/profile/pages/travel_documents_page.dart';
import '../../features/profile/pages/payment_methods_page.dart';
import '../../features/profile/pages/address_book_page.dart';
import '../../features/profile/pages/notifications_page.dart';
import '../../features/profile/pages/profile_page.dart';
import '../../features/profile/pages/settings_page.dart';
import '../../features/profile/pages/theme_settings_page.dart';
import '../../features/info/pages/about_page.dart';
import '../../features/info/pages/contact_page.dart';
import '../../features/info/pages/support_chat_page.dart';
import '../../features/info/pages/terms_page.dart';

// همه ۳۸ صفحه ساخته شدن — دیگه نیازی به PlaceholderPage نیست

// ─── نام مسیرها ─────────────────────────────────────────
class AppRoutes {
  AppRoutes._();

  // Auth — ساخته شده ✅
  static const splash = '/';
  static const languageSelection = '/language-selection';
  static const login = '/login';
  static const register = '/register';
  static const otp = '/otp';
  static const forgotPassword = '/forgot-password';

  // Main — هنوز placeholder، به مرور با صفحات واقعی جایگزین می‌شن
  static const home = '/home';
  static const flightSearch = '/flights/search';
  static const flightResults = '/flights/results';
  static const flightDetails = '/flights/details';
  static const passengerInfo = '/flights/passengers';
  static const seatSelection = '/flights/seats';
  static const payment = '/payment';
  static const bookingSuccess = '/booking-success';

  // Hotel
  static const hotelSearch = '/hotels/search';
  static const hotelResults = '/hotels/results';
  static const hotelDetails = '/hotels/details';
  static const roomSelection = '/hotels/rooms';
  static const hotelCheckout = '/hotels/checkout';

  // Tours
  static const toursList = '/tours';
  static const tourDetails = '/tours/details';
  static const tourBooking = '/tours/booking';

  // Visa
  static const visaServices = '/visa';
  static const visaApplication = '/visa/apply';

  // Transfer
  static const airportTransfer = '/transfer';
  static const transferBooking = '/transfer/booking';

  // User
  static const myBookings = '/my-bookings';
  static const bookingDetails = '/my-bookings/details';
  static const favorites = '/favorites';
  static const notifications = '/notifications';
  static const profile = '/profile';
  static const personalInfo = '/profile/personal-info';
  static const editPersonalInfo = '/profile/personal-info/edit';
  static const travelDocuments = '/profile/documents';
  static const paymentMethods = '/profile/payment-methods';
  static const addressBook = '/profile/address-book';
  static const settings = '/settings';
  static const languageSettings = '/settings/language';
  static const themeSettings = '/settings/theme';

  // Extra
  static const about = '/about';
  static const contact = '/contact';
  static const supportChat = '/support';
  static const terms = '/terms';
}

// ─── Provider برای router ──────────────────────────────────
// نکته: فعلاً ShellRoute و BottomNav رو حذف کردیم تا کل اپ
// بدون نیاز به ساخت Home/MyBookings/Favorites/Profile کامل اجرا بشه.
// وقتی صفحات اصلی رو ساختیم، ShellRoute رو برمی‌گردونیم.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // ════════════════════════════════════════════════════
      // ✅ صفحات ساخته‌شده — Auth
      // ════════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.languageSelection,
        builder: (_, __) => const LanguageSelectionPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          final redirect = state.uri.queryParameters['redirect'];
          return LoginPage(redirectTo: redirect);
        },
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, __) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) {
          final phone = state.uri.queryParameters['phone'] ?? '';
          return OtpPage(phone: phone);
        },
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (_, __) => const ForgotPasswordPage(),
      ),

      // ════════════════════════════════════════════════════
      // ✅ صفحات ساخته‌شده — Main / Flights
      // ════════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.home,
        builder: (_, __) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.flightSearch,
        builder: (_, __) => const FlightSearchPage(),
      ),
      GoRoute(
        path: AppRoutes.flightResults,
        builder: (_, __) => const FlightResultsPage(),
      ),
      GoRoute(
        path: AppRoutes.flightDetails,
        builder: (context, state) {
          final flightId = state.uri.queryParameters['id'] ?? '';
          return FlightDetailsPage(flightId: flightId);
        },
      ),
      GoRoute(
        path: AppRoutes.passengerInfo,
        builder: (_, __) => const PassengerInfoPage(),
      ),
      GoRoute(
        path: AppRoutes.seatSelection,
        builder: (_, __) => const SeatSelectionPage(),
      ),
      GoRoute(
        path: AppRoutes.payment,
        builder: (_, __) => const PaymentPage(),
      ),
      GoRoute(
        path: AppRoutes.bookingSuccess,
        builder: (_, __) => const BookingSuccessPage(),
      ),
      GoRoute(
        path: AppRoutes.hotelSearch,
        builder: (_, __) => const HotelSearchPage(),
      ),
      GoRoute(
        path: AppRoutes.hotelResults,
        builder: (_, __) => const HotelResultsPage(),
      ),
      GoRoute(
        path: AppRoutes.hotelDetails,
        builder: (context, state) {
          final hotelId = state.uri.queryParameters['id'] ?? '';
          return HotelDetailsPage(hotelId: hotelId);
        },
      ),
      GoRoute(
        path: AppRoutes.roomSelection,
        builder: (context, state) {
          final hotelId = state.uri.queryParameters['hotelId'] ?? '';
          return RoomSelectionPage(hotelId: hotelId);
        },
      ),
      GoRoute(
        path: AppRoutes.hotelCheckout,
        builder: (context, state) {
          final hotelId = state.uri.queryParameters['hotelId'] ?? '';
          final roomId = state.uri.queryParameters['roomId'] ?? '';
          return HotelCheckoutPage(hotelId: hotelId, roomId: roomId);
        },
      ),
      GoRoute(
        path: AppRoutes.tourDetails,
        builder: (context, state) {
          final tourId = state.uri.queryParameters['id'] ?? '';
          return TourDetailsPage(tourId: tourId);
        },
      ),
      GoRoute(
        path: AppRoutes.tourBooking,
        builder: (context, state) {
          final tourId = state.uri.queryParameters['id'] ?? '';
          return TourBookingPage(tourId: tourId);
        },
      ),
      GoRoute(
        path: AppRoutes.visaServices,
        builder: (_, __) => const VisaServicesPage(),
      ),
      GoRoute(
        path: AppRoutes.visaApplication,
        builder: (context, state) {
          final visaId = state.uri.queryParameters['id'] ?? '';
          return VisaApplicationPage(visaId: visaId);
        },
      ),
      GoRoute(
        path: AppRoutes.airportTransfer,
        builder: (_, __) => const AirportTransferPage(),
      ),
      GoRoute(
        path: AppRoutes.transferBooking,
        builder: (_, __) => const TransferBookingPage(),
      ),
      GoRoute(
        path: AppRoutes.myBookings,
        builder: (_, __) => const MyBookingsPage(),
      ),
      GoRoute(
        path: AppRoutes.bookingDetails,
        builder: (context, state) {
          final bookingId = state.uri.queryParameters['id'] ?? '';
          return BookingDetailsPage(bookingId: bookingId);
        },
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (_, __) => const FavoritesPage(),
      ),
      GoRoute(
        path: AppRoutes.personalInfo,
        builder: (_, __) => const PersonalInformationPage(),
      ),
      GoRoute(
        path: AppRoutes.editPersonalInfo,
        builder: (_, __) => const EditPersonalInfoPage(),
      ),
      GoRoute(
        path: AppRoutes.travelDocuments,
        builder: (_, __) => const TravelDocumentsPage(),
      ),
      GoRoute(
        path: AppRoutes.paymentMethods,
        builder: (_, __) => const PaymentMethodsPage(),
      ),
      GoRoute(
        path: AppRoutes.addressBook,
        builder: (_, __) => const AddressBookPage(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, __) => const NotificationsPage(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, __) => const ProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, __) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.languageSettings,
        builder: (_, __) => const LanguageSettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.themeSettings,
        builder: (_, __) => const ThemeSettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.about,
        builder: (_, __) => const AboutPage(),
      ),
      GoRoute(
        path: AppRoutes.contact,
        builder: (_, __) => const ContactPage(),
      ),
      GoRoute(
        path: AppRoutes.supportChat,
        builder: (_, __) => const SupportChatPage(),
      ),
      GoRoute(
        path: AppRoutes.terms,
        builder: (_, __) => const TermsPage(),
      ),

      // ════════════════════════════════════════════════════
      // ✅ همه ۳۸ صفحه تکمیل شد!
      // ════════════════════════════════════════════════════
      GoRoute(
        path: AppRoutes.toursList,
        builder: (_, __) => const ToursListPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('صفحه پیدا نشد: ${state.error}')),
    ),
  );
});
