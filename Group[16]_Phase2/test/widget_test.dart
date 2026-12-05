import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:stayease/routes/app_routes.dart';
import 'package:stayease/screens/app_screens.dart';
import 'package:stayease/state/app_state.dart';
import 'package:stayease/theme/app_theme.dart';

Widget _wrapWithApp(Widget child) {
  return ChangeNotifierProvider<AppState>(
    create: (_) => AppState(),
    child: MaterialApp(
      theme: AppTheme.lightTheme(),
      home: child,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    ),
  );
}

void main() {
  testWidgets('LoginScreen renders and validates empty submission', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrapWithApp(const LoginScreen()));
    expect(find.text('StayEase'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);

    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your email address'), findsOneWidget);
  });

  testWidgets('HomeSearchScreen navigates to SearchResultsScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrapWithApp(const HomeSearchScreen()));
    expect(find.text('Find your perfect stay'), findsOneWidget);
    expect(find.text('Cairo'), findsOneWidget);
    expect(find.text('Hurghada'), findsOneWidget);

    await tester.tap(find.text('Search hotels'));
    await tester.pumpAndSettle();
    expect(find.text('Search results'), findsOneWidget);
    expect(find.text('Blue Bay Resort'), findsOneWidget);
  });

  testWidgets('HotelDetails -> RoomSelection -> BookingCheckout flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrapWithApp(const HotelDetailsScreen()));
    expect(find.text('Blue Bay Resort'), findsOneWidget);
    expect(find.text('Select room'), findsOneWidget);

    await tester.ensureVisible(find.text('Select room'));
    await tester.tap(find.text('Select room'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your room'), findsOneWidget);
    expect(find.text('Deluxe Double Room'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Complete your booking'), findsOneWidget);
    expect(find.text('EGP 8,400'), findsOneWidget);
  });

  testWidgets('SettingsScreen renders profile and preferences', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrapWithApp(const SettingsScreen()));
    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Omar Hassan'), findsOneWidget);
    expect(find.text('Gold member'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Currency'), findsOneWidget);
  });

  testWidgets('SignInOptions, ForgotPassword, and BookingConfirmation render', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrapWithApp(const SignInOptionsScreen()));
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);

    await tester.pumpWidget(_wrapWithApp(const ForgotPasswordScreen()));
    expect(find.text('Forget password?'), findsOneWidget);
    expect(find.text('Send reset link'), findsOneWidget);

    await tester.pumpWidget(_wrapWithApp(const BookingConfirmationScreen()));
    expect(find.text('Booking confirmed!'), findsOneWidget);
    expect(find.text('SE-2026-10482'), findsOneWidget);
    expect(find.text('View my bookings'), findsOneWidget);
  });
}
