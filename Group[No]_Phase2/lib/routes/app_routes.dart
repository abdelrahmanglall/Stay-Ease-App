import 'package:flutter/material.dart';

import '../screens/app_screens.dart';

/// Named route constants for all 10 StayEase screens + splash entry.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String signInOptions = '/sign-in-options';
  static const String forgotPassword = '/forgot-password';
  static const String homeSearch = '/home-search';
  static const String searchResults = '/search-results';
  static const String hotelDetails = '/hotel-details';
  static const String roomSelection = '/room-selection';
  static const String bookingCheckout = '/booking-checkout';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    Widget page;
    switch (routeSettings.name) {
      case splash:
        page = const SplashScreen();
        break;
      case login:
        page = const LoginScreen();
        break;
      case signInOptions:
        page = const SignInOptionsScreen();
        break;
      case forgotPassword:
        page = const ForgotPasswordScreen();
        break;
      case homeSearch:
        final tabIndex = routeSettings.arguments is int
            ? routeSettings.arguments as int
            : 0;
        page = HomeSearchScreen(initialTabIndex: tabIndex);
        break;
      case searchResults:
        page = const SearchResultsScreen();
        break;
      case hotelDetails:
        page = const HotelDetailsScreen();
        break;
      case roomSelection:
        page = const RoomSelectionScreen();
        break;
      case bookingCheckout:
        page = const BookingCheckoutScreen();
        break;
      case bookingConfirmation:
        page = const BookingConfirmationScreen();
        break;
      case settings:
        page = const SettingsScreen();
        break;
      default:
        page = const LoginScreen();
    }

    return PageRouteBuilder<dynamic>(
      settings: routeSettings,
      pageBuilder: (_, _, _) => page,
      transitionDuration: const Duration(milliseconds: 220),
      transitionsBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.03, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
