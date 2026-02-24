import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'local_storage/hive_init.dart';
import 'presentation/navigation/app_router.dart';

// Repositories
import 'data/repositories/impl/mock_auth_repository.dart';
import 'data/repositories/impl/mock_booking_repository.dart';
import 'data/repositories/payment_repository.dart';
import 'data/repositories/tracking_repository.dart';

// BLoCs
import 'logic/blocs/auth/auth_bloc.dart';
import 'logic/blocs/booking/booking_bloc.dart';
import 'logic/blocs/driver/driver_bloc.dart';
import 'logic/blocs/payment/payment_bloc.dart';
import 'logic/blocs/tracking/tracking_bloc.dart';

// Models
import 'data/models/user_model.dart';
import 'data/models/booking_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Disable google_fonts network fetching — use bundled TTF assets instead
  GoogleFonts.config.allowRuntimeFetching = false;

  // Initialize Local Storage
  await HiveInit.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MockAuthRepository>(
          create: (_) =>
              MockAuthRepository(Hive.box<UserModel>(AppConstants.userBox)),
        ),
        RepositoryProvider<MockBookingRepository>(
          create: (_) => MockBookingRepository(
              Hive.box<BookingModel>(AppConstants.bookingBox)),
        ),
        RepositoryProvider<MockPaymentRepository>(
          create: (_) => MockPaymentRepository(),
        ),
        RepositoryProvider<MockTrackingRepository>(
          create: (_) => MockTrackingRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<MockAuthRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => BookingBloc(
              bookingRepository: context.read<MockBookingRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => DriverBloc(),
          ),
          BlocProvider(
            create: (context) => PaymentBloc(
              paymentRepository: context.read<MockPaymentRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => TrackingBloc(
              trackingRepository: context.read<MockTrackingRepository>(),
            ),
          ),
        ],
        child: MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          routerConfig: AppRouter.router,
        ),
      ),
    );
  }
}
