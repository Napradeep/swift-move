import 'package:go_router/go_router.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/otp_login_screen.dart';
import '../screens/auth/mode_select_screen.dart';
import '../screens/customer/home/customer_home_screen.dart';
import '../screens/customer/booking/booking_setup_screen.dart';
import '../screens/customer/booking/vehicle_selection_screen.dart';
import '../screens/customer/booking/booking_confirmation_screen.dart';
import '../screens/customer/tracking/live_tracking_screen.dart';
import '../screens/customer/history/booking_history_screen.dart';
import '../screens/customer/history/invoice_screen.dart';
import '../screens/customer/payment/payment_screen.dart';
import '../screens/customer/review/ratings_screen.dart';
import '../screens/customer/profile/profile_screen.dart';
import '../screens/driver/home/driver_home_screen.dart';
import '../screens/driver/trip/active_trip_screen.dart';
import '../screens/driver/trip/proof_upload_screen.dart';
import '../screens/driver/earnings/earnings_dashboard_screen.dart';
import '../screens/driver/wallet/wallet_screen.dart';
import '../screens/driver/auth/driver_registration_screen.dart';
import '../screens/driver/onboarding/kyc_upload_screen.dart';
import '../screens/driver/onboarding/vehicle_reg_screen.dart';
import '../../data/models/booking_model.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/mode-select',
        builder: (context, state) => const ModeSelectScreen(),
      ),
      GoRoute(
        path: '/auth/login',
        builder: (context, state) {
          final mode = state.uri.queryParameters['mode'] ?? 'customer';
          return OtpLoginScreen(mode: mode);
        },
      ),
      // Customer Routes
      GoRoute(
        path: '/customer/home',
        builder: (context, state) => const CustomerHomeScreen(),
      ),
      GoRoute(
        path: '/customer/booking/setup',
        builder: (context, state) => const BookingSetupScreen(),
      ),
      GoRoute(
        path: '/customer/booking/vehicle',
        builder: (context, state) => const VehicleSelectionScreen(),
      ),
      GoRoute(
        path: '/customer/booking/confirmation',
        builder: (context, state) {
          final booking = state.extra as BookingModel;
          return BookingConfirmationScreen(booking: booking);
        },
      ),
      GoRoute(
        path: '/customer/tracking/:bookingId',
        builder: (context, state) => LiveTrackingScreen(
          bookingId: state.pathParameters['bookingId']!,
        ),
      ),
      GoRoute(
        path: '/customer/history',
        builder: (context, state) => const BookingHistoryScreen(),
      ),
      GoRoute(
        path: '/customer/invoice',
        builder: (context, state) {
          final details = state.extra as Map<String, dynamic>;
          return InvoiceScreen(tripDetails: details);
        },
      ),
      GoRoute(
        path: '/customer/payment',
        builder: (context, state) {
          final amount = state.extra as double;
          return PaymentScreen(amount: amount);
        },
      ),
      GoRoute(
        path: '/customer/ratings/:bookingId',
        builder: (context, state) => RatingsScreen(
          bookingId: state.pathParameters['bookingId']!,
        ),
      ),
      GoRoute(
        path: '/customer/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      // Driver Routes
      GoRoute(
        path: '/driver/auth/register',
        builder: (context, state) => const DriverRegistrationScreen(),
      ),
      GoRoute(
        path: '/driver/onboarding/kyc',
        builder: (context, state) => const KycUploadScreen(),
      ),
      GoRoute(
        path: '/driver/onboarding/vehicle',
        builder: (context, state) => const VehicleRegScreen(),
      ),
      GoRoute(
        path: '/driver/home',
        builder: (context, state) => const DriverHomeScreen(),
      ),
      GoRoute(
        path: '/driver/trip/active',
        builder: (context, state) => const ActiveTripScreen(),
      ),
      GoRoute(
        path: '/driver/trip/proof/:bookingId',
        builder: (context, state) => ProofUploadScreen(
          bookingId: state.pathParameters['bookingId']!,
        ),
      ),
      GoRoute(
        path: '/driver/earnings',
        builder: (context, state) => const EarningsDashboardScreen(),
      ),
      GoRoute(
        path: '/driver/wallet',
        builder: (context, state) => const WalletScreen(),
      ),
    ],
  );
}
