import 'package:flutter/material.dart';

import '../screens/booking_screen.dart';
import '../screens/history_screen.dart';
import '../screens/home_screen.dart';
import '../screens/parking_details_screen.dart';
import '../screens/parking_slots_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String slots = '/slots';
  static const String details = '/details';
  static const String booking = '/booking';
  static const String history = '/history';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(
      RouteSettings settings,
      ) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      case slots:
        return MaterialPageRoute(
          builder: (_) => const ParkingSlotsScreen(),
        );

      case details:
        return MaterialPageRoute(
          builder: (_) =>
          const ParkingDetailsScreen(),
          settings: settings,
        );

      case booking:
        return MaterialPageRoute(
          builder: (_) => const BookingScreen(),
          settings: settings,
        );

      case history:
        return MaterialPageRoute(
          builder: (_) => const HistoryScreen(),
        );

      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
    }
  }
}