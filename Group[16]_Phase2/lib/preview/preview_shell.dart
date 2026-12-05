import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../routes/app_routes.dart';
import '../screens/app_screens.dart';
import '../theme/app_colors.dart';

class _PreviewScreenEntry {
  final String number;
  final String title;
  final String route;
  final Widget Function() builder;

  const _PreviewScreenEntry({
    required this.number,
    required this.title,
    required this.route,
    required this.builder,
  });
}

/// Web mobile preview launcher allowing direct access to all 10 StayEase screens
/// and a Clean Screenshot Mode with no preview chrome.
class PreviewShell extends StatefulWidget {
  const PreviewShell({super.key});

  @override
  State<PreviewShell> createState() => _PreviewShellState();
}

class _PreviewShellState extends State<PreviewShell> {
  static const Size _phoneSize = Size(390, 844);

  static final List<_PreviewScreenEntry> _screens = [
    _PreviewScreenEntry(
      number: '01',
      title: 'Login Screen',
      route: AppRoutes.login,
      builder: () => const LoginScreen(),
    ),
    _PreviewScreenEntry(
      number: '02',
      title: 'Sign In Options Screen',
      route: AppRoutes.signInOptions,
      builder: () => const SignInOptionsScreen(),
    ),
    _PreviewScreenEntry(
      number: '03',
      title: 'Forgot Password Screen',
      route: AppRoutes.forgotPassword,
      builder: () => const ForgotPasswordScreen(),
    ),
    _PreviewScreenEntry(
      number: '04',
      title: 'Home Search Screen',
      route: AppRoutes.homeSearch,
      builder: () => const HomeSearchScreen(),
    ),
    _PreviewScreenEntry(
      number: '05',
      title: 'Search Results Screen',
      route: AppRoutes.searchResults,
      builder: () => const SearchResultsScreen(),
    ),
    _PreviewScreenEntry(
      number: '06',
      title: 'Hotel Details Screen',
      route: AppRoutes.hotelDetails,
      builder: () => const HotelDetailsScreen(),
    ),
    _PreviewScreenEntry(
      number: '07',
      title: 'Room Selection Screen',
      route: AppRoutes.roomSelection,
      builder: () => const RoomSelectionScreen(),
    ),
    _PreviewScreenEntry(
      number: '08',
      title: 'Booking Checkout Screen',
      route: AppRoutes.bookingCheckout,
      builder: () => const BookingCheckoutScreen(),
    ),
    _PreviewScreenEntry(
      number: '09',
      title: 'Booking Confirmation Screen',
      route: AppRoutes.bookingConfirmation,
      builder: () => const BookingConfirmationScreen(),
    ),
    _PreviewScreenEntry(
      number: '10',
      title: 'Settings Screen',
      route: AppRoutes.settings,
      builder: () => const SettingsScreen(),
    ),
  ];

  late int _selectedIndex;
  late bool _cleanScreenshotMode;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final params = Uri.base.queryParameters;
    final rawScreen = int.tryParse(params['screen'] ?? '');
    _selectedIndex =
        (rawScreen != null && rawScreen >= 1 && rawScreen <= _screens.length)
        ? rawScreen - 1
        : 0;
    _cleanScreenshotMode = params['clean'] == '1' || params['clean'] == 'true';
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _selectScreen(int index) {
    setState(() => _selectedIndex = index);
  }

  void _toggleCleanMode([bool? value]) {
    setState(() {
      _cleanScreenshotMode = value ?? !_cleanScreenshotMode;
    });
  }

  Widget _buildPhoneViewport() {
    final entry = _screens[_selectedIndex];
    final phoneContent = MediaQuery(
      data: const MediaQueryData(
        size: _phoneSize,
        devicePixelRatio: 2.0,
        padding: EdgeInsets.only(top: 12, bottom: 12),
      ),
      child: SizedBox(
        width: _phoneSize.width,
        height: _phoneSize.height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Navigator(
            key: ValueKey<String>(entry.route),
            onGenerateInitialRoutes: (_, _) => [
              MaterialPageRoute<void>(builder: (_) => entry.builder()),
            ],
            onGenerateRoute: AppRoutes.onGenerateRoute,
          ),
        ),
      ),
    );

    return FittedBox(
      fit: BoxFit.contain,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.divider, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: phoneContent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape &&
            _cleanScreenshotMode) {
          _toggleCleanMode(false);
        }
      },
      child: Scaffold(
        backgroundColor: _cleanScreenshotMode
            ? Colors.white
            : const Color(0xFFF1F5F9),
        body: _cleanScreenshotMode
            ? GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => _toggleCleanMode(false),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: GestureDetector(
                      onTap: () {},
                      child: _buildPhoneViewport(),
                    ),
                  ),
                ),
              )
            : Row(
                children: [
                  Material(
                    color: Colors.white,
                    child: Container(
                      width: 270,
                      decoration: const BoxDecoration(
                        border: Border(
                          right: BorderSide(color: AppColors.divider),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'StayEase Preview',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Select any screen (${_screens.length} total)',
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Divider(height: 1),
                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              itemCount: _screens.length,
                              itemBuilder: (_, index) {
                                final item = _screens[index];
                                final selected = index == _selectedIndex;
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 2,
                                  ),
                                  child: ListTile(
                                    dense: true,
                                    selected: selected,
                                    selectedTileColor: AppColors.primaryLight,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    leading: CircleAvatar(
                                      radius: 13,
                                      backgroundColor: selected
                                          ? AppColors.primary
                                          : AppColors.divider,
                                      child: Text(
                                        item.number,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: selected
                                              ? Colors.white
                                              : AppColors.textPrimary,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      item.title,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: selected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: selected
                                            ? AppColors.primaryDark
                                            : AppColors.textPrimary,
                                      ),
                                    ),
                                    onTap: () => _selectScreen(index),
                                  ),
                                );
                              },
                            ),
                          ),
                          const Divider(height: 1),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 44,
                                  child: ElevatedButton.icon(
                                    onPressed: () => _toggleCleanMode(true),
                                    icon: const Icon(
                                      Icons.camera_alt_outlined,
                                      size: 18,
                                    ),
                                    label: const Text('Clean Screenshot Mode'),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  height: 40,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.of(context)
                                          .pushNamed(AppRoutes.splash);
                                    },
                                    child: const Text('Run Full App Flow'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: _buildPhoneViewport(),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
