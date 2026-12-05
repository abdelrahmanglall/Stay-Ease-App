import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_models.dart';
import '../routes/app_routes.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/reusable_widgets.dart';

/// Branded splash screen with the StayEase logo.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    Future<void>.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/images/stayease_logo.png',
                  width: 96,
                  height: 96,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Text(
                'StayEase',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Transparent hotel booking',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Screen 1: Primary Login Screen (`Log in`).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AppState>().signIn(email: _emailController.text);
      Navigator.of(context).pushReplacementNamed(AppRoutes.homeSearch);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StayEaseBrandHeader(),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'Welcome back',
                  style: Theme.of(context).textTheme.displaySmall
                      ?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Signin to continue your journey.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xl),
                LabeledTextField(
                  label: 'Email address',
                  hintText: 'name@example.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final v = value?.trim() ?? '';
                    if (v.isEmpty) return 'Please enter your email address';
                    if (!v.contains('@')) return 'Please enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                LabeledTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  onToggleObscure: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  validator: (value) {
                    if ((value ?? '').length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.forgotPassword);
                    },
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                PrimaryButton(label: 'Log in', onPressed: _submit),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context)
                            .pushNamed(AppRoutes.signInOptions);
                      },
                      child: const Text(
                        'More sign-in options',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.homeSearch);
                      },
                      child: const Text(
                        'Browse as guest',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Screen 2: Extended Sign In Screen (`Sign in`, `Remember me`, `Continue with Google`, `Create account`).
class SignInOptionsScreen extends StatefulWidget {
  const SignInOptionsScreen({super.key});

  @override
  State<SignInOptionsScreen> createState() => _SignInOptionsScreenState();
}

class _SignInOptionsScreenState extends State<SignInOptionsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signInWithEmail() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AppState>().signIn(email: _emailController.text);
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRoutes.homeSearch, (route) => false);
    }
  }

  void _showCreateAccountSheet() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final sheetFormKey = GlobalKey<FormState>();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Form(
          key: sheetFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create account',
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.md),
              LabeledTextField(
                label: 'Full name',
                hintText: 'Omar Hassan',
                controller: nameCtrl,
                validator: (v) =>
                    (v?.trim().isEmpty ?? true) ? 'Enter your name' : null,
              ),
              const SizedBox(height: AppSpacing.md),
              LabeledTextField(
                label: 'Email address',
                hintText: 'name@example.com',
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    !(v?.contains('@') ?? false) ? 'Enter valid email' : null,
              ),
              const SizedBox(height: AppSpacing.md),
              LabeledTextField(
                label: 'Password',
                hintText: 'Minimum 6 characters',
                controller: passCtrl,
                obscureText: true,
                validator: (v) =>
                    (v?.length ?? 0) < 6 ? 'Minimum 6 characters' : null,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Create account',
                onPressed: () {
                  if (sheetFormKey.currentState?.validate() ?? false) {
                    final state = context.read<AppState>();
                    state.updateProfile(
                      fullName: nameCtrl.text.trim(),
                      email: emailCtrl.text.trim(),
                    );
                    state.signIn(email: emailCtrl.text.trim());
                    Navigator.of(ctx).pop();
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.homeSearch,
                      (route) => false,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StayEaseBrandHeader(),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'Welcome back',
                  style: Theme.of(context).textTheme.displaySmall
                      ?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Sign in to continue your journey.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xl),
                LabeledTextField(
                  label: 'Email address',
                  hintText: 'name@example.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.isEmpty || !s.contains('@')) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                LabeledTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  onToggleObscure: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  validator: (v) {
                    if ((v ?? '').length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Checkbox(
                      value: appState.rememberMe,
                      activeColor: AppColors.primary,
                      onChanged: (val) => appState.setRememberMe(val ?? false),
                    ),
                    Text(
                      'Remember me',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                PrimaryButton(label: 'Sign in', onPressed: _signInWithEmail),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      child: Text(
                        'OR CONTINUE WITH',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                SecondaryButton(
                  label: 'Continue with Google',
                  leading: const Icon(
                    Icons.g_mobiledata_rounded,
                    size: 24,
                    color: AppColors.primary,
                  ),
                  onPressed: () {
                    appState.signIn(email: 'omar.hassan@example.com');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Signed in with Google (Demo)'),
                      ),
                    );
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.homeSearch,
                      (route) => false,
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    TextButton(
                      onPressed: _showCreateAccountSheet,
                      child: const Text(
                        'Create account',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Center(
                  child: Text(
                    'By continuing, you agree to our Terms of Service and Privacy Policy.',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Screen 3: Forgot Password Screen.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _sendResetLink() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Password reset link sent to ${_emailController.text.trim()}',
          ),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StayEaseBrandHeader(),
                const SizedBox(height: AppSpacing.xxl),
                Center(
                  child: Text(
                    'Forget password?',
                    style: Theme.of(context).textTheme.displaySmall
                        ?.copyWith(fontSize: 28),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: Text(
                    "Enter your email address and we'll send you a link to reset your password",
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                LabeledTextField(
                  label: 'Email address',
                  hintText: 'name@example.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.isEmpty || !s.contains('@')) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                LabeledTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  onToggleObscure: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                ),
                const SizedBox(height: AppSpacing.xxl),
                PrimaryButton(
                  label: 'Send reset link',
                  onPressed: _sendResetLink,
                ),
                const SizedBox(height: AppSpacing.lg),
                SecondaryButton(
                  label: 'Back to Sign In',
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Screen 4: Home Search Screen (`Explore`) with integrated `Trips` and `Saved` views.
class HomeSearchScreen extends StatefulWidget {
  final int initialTabIndex;

  const HomeSearchScreen({super.key, this.initialTabIndex = 0});

  @override
  State<HomeSearchScreen> createState() => _HomeSearchScreenState();
}

class _HomeSearchScreenState extends State<HomeSearchScreen> {
  late int _tabIndex;
  late final TextEditingController _destinationController;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTabIndex;
    _destinationController = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isCheckIn}) async {
    final now = DateTime(2026, 11, 12);
    final picked = await showDatePicker(
      context: context,
      initialDate: isCheckIn ? now : now.add(const Duration(days: 3)),
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2027, 12, 31),
    );
    if (picked != null && mounted) {
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      final label = '${picked.day} ${months[picked.month - 1]} ${picked.year}';
      final state = context.read<AppState>();
      if (isCheckIn) {
        state.updateSearchParams(checkInLabel: label);
      } else {
        state.updateSearchParams(checkOutLabel: label);
      }
    }
  }

  void _showGuestsSheet() {
    final state = context.read<AppState>();
    int guests = state.guests;
    int rooms = state.rooms;

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Guests & rooms',
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Guests', style: TextStyle(fontSize: 16)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: guests > 1
                            ? () => setSheetState(() => guests--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('$guests', style: const TextStyle(fontSize: 16)),
                      IconButton(
                        onPressed: () => setSheetState(() => guests++),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Rooms', style: TextStyle(fontSize: 16)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: rooms > 1
                            ? () => setSheetState(() => rooms--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('$rooms', style: const TextStyle(fontSize: 16)),
                      IconButton(
                        onPressed: () => setSheetState(() => rooms++),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Apply',
                onPressed: () {
                  state.updateSearchParams(guests: guests, rooms: rooms);
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _searchHotels([String? overrideDestination]) async {
    final dest = overrideDestination ?? _destinationController.text.trim();
    await context.read<AppState>().executeSearch(
      destination: dest.isEmpty ? 'Hurghada' : dest,
    );
    if (mounted) {
      Navigator.of(context).pushNamed(AppRoutes.searchResults);
    }
  }

  Widget _buildExploreTab(AppState appState) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fieldFill = isDark ? AppColors.darkInputFill : AppColors.inputFill;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StayEaseBrandHeader(),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Find your perfect stay',
            style: Theme.of(context).textTheme.displaySmall
                ?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Hotels that fit your trip and your budget.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Destination',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _destinationController,
                    decoration: InputDecoration(
                      hintText: 'Where are you going?',
                      filled: true,
                      fillColor: fieldFill,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Check-in',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            InkWell(
                              onTap: () => _pickDate(isCheckIn: true),
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.md,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: fieldFill,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  appState.checkInLabel,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Check-out',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            InkWell(
                              onTap: () => _pickDate(isCheckIn: false),
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.md,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: fieldFill,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  appState.checkOutLabel,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Guests & rooms',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  InkWell(
                    onTap: _showGuestsSheet,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: fieldFill,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${appState.guests} guests · ${appState.rooms} room',
                        style: Theme.of(context).textTheme.bodyLarge
                            ?.copyWith(fontSize: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Search hotels',
            isLoading: appState.isLoadingSearch,
            onPressed: () => _searchHotels(),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Popular destinations',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: appState.popularDestinations.map((dest) {
              final isLast = dest == appState.popularDestinations.last;
              final bgColor = dest.useWarmTint
                  ? AppColors.accentLight
                  : AppColors.primaryLight;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: isLast ? 0 : AppSpacing.md),
                  child: InkWell(
                    onTap: () {
                      _destinationController.text = dest.name;
                      _searchHotels(dest.name);
                    },
                    borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                    child: Container(
                      height: 112,
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.cardRadius,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        dest.name,
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTripsTab(AppState appState) {
    final bookings = appState.bookings;
    if (bookings.isEmpty) {
      return EmptyStateView(
        icon: Icons.confirmation_number_outlined,
        title: 'No bookings yet',
        subtitle: 'Your upcoming and past hotel stays will appear here.',
        actionLabel: 'Explore hotels',
        onAction: () => setState(() => _tabIndex = 0),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My bookings',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: ListView.separated(
              itemCount: bookings.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (_, index) {
                final b = bookings[index];
                final isCancelled = b.status == BookingStatus.cancelled;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              b.referenceCode,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isCancelled
                                    ? AppColors.error.withValues(alpha: 0.1)
                                    : AppColors.success.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                isCancelled ? 'Cancelled' : 'Confirmed',
                                style: TextStyle(
                                  color: isCancelled
                                      ? AppColors.error
                                      : AppColors.success,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          '${b.hotel.name} · ${b.hotel.city}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${b.room.name} · ${b.dateRangeLabel}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formatEgp(b.room.totalPrice),
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                            if (!isCancelled)
                              TextButton(
                                onPressed: () {
                                  appState.cancelBooking(b.referenceCode);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Booking ${b.referenceCode} cancelled',
                                      ),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Cancel booking',
                                  style: TextStyle(color: AppColors.error),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedTab(AppState appState) {
    final saved = appState.savedHotels;
    if (saved.isEmpty) {
      return EmptyStateView(
        icon: Icons.favorite_border_rounded,
        title: 'No saved hotels',
        subtitle: 'Tap the heart icon on any hotel to save it for later.',
        actionLabel: 'Explore hotels',
        onAction: () => setState(() => _tabIndex = 0),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Saved hotels',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: ListView.separated(
              itemCount: saved.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (_, index) {
                final hotel = saved[index];
                return HotelResultCard(
                  hotel: hotel,
                  isFavorite: true,
                  onToggleFavorite: () => appState.toggleFavorite(hotel.id),
                  onTap: () {
                    appState.selectHotel(hotel);
                    Navigator.of(context).pushNamed(AppRoutes.hotelDetails);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    Widget body;
    if (_tabIndex == 1) {
      body = _buildTripsTab(appState);
    } else if (_tabIndex == 2) {
      body = _buildSavedTab(appState);
    } else {
      body = _buildExploreTab(appState);
    }

    return Scaffold(
      body: SafeArea(child: body),
      bottomNavigationBar: StayEaseBottomNav(
        currentIndex: _tabIndex,
        onTap: (index) {
          if (index == 3) {
            Navigator.of(context).pushReplacementNamed(AppRoutes.settings);
          } else {
            setState(() => _tabIndex = index);
          }
        },
      ),
    );
  }
}

/// Screen 5: Search Results Screen.
class SearchResultsScreen extends StatelessWidget {
  const SearchResultsScreen({super.key});

  void _showFiltersSheet(BuildContext context) {
    final state = context.read<AppState>();
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Consumer<AppState>(
        builder: (ctx, appState, _) => Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Filters', style: Theme.of(ctx).textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.md),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Free cancellation only'),
                activeThumbColor: AppColors.primary,
                value: appState.freeCancellationOnly,
                onChanged: (val) => state.setFreeCancellationOnly(val),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Show results',
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSortSheet(BuildContext context) {
    final state = context.read<AppState>();
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sort by', style: Theme.of(ctx).textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),
            ...HotelSortOption.values.map((opt) {
              final label = switch (opt) {
                HotelSortOption.recommended => 'Recommended',
                HotelSortOption.priceLowToHigh => 'Price: Low to High',
                HotelSortOption.priceHighToLow => 'Price: High to Low',
                HotelSortOption.ratingHighToLow => 'Rating: Highest first',
              };
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(label),
                trailing: state.sortOption == opt
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () {
                  state.setSortOption(opt);
                  Navigator.of(ctx).pop();
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final hotels = appState.searchResults;
    final sortLabel = switch (appState.sortOption) {
      HotelSortOption.recommended => 'Recommended',
      HotelSortOption.priceLowToHigh => 'Price low–high',
      HotelSortOption.priceHighToLow => 'Price high–low',
      HotelSortOption.ratingHighToLow => 'Top rated',
    };

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.of(context).maybePop(),
                    borderRadius: BorderRadius.circular(8),
                    child: const Icon(Icons.chevron_left, size: 28),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    'Search results',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                appState.searchSummaryText,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () => _showFiltersSheet(context),
                        child: Text(
                          appState.freeCancellationOnly
                              ? 'Filters (1)'
                              : 'Filters',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xl),
                      InkWell(
                        onTap: () => _showSortSheet(context),
                        child: Text(
                          'Sort: $sortLabel',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: hotels.isEmpty
                    ? EmptyStateView(
                        icon: Icons.search_off_rounded,
                        title: 'No matching hotels',
                        subtitle: 'Try clearing your filters to see all available stays.',
                        actionLabel: 'Clear filters',
                        onAction: () => appState.setFreeCancellationOnly(false),
                      )
                    : ListView.separated(
                        itemCount: hotels.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.md),
                        itemBuilder: (_, index) {
                          final hotel = hotels[index];
                          return HotelResultCard(
                            hotel: hotel,
                            isFavorite: appState.isFavorite(hotel.id),
                            onToggleFavorite: () =>
                                appState.toggleFavorite(hotel.id),
                            onTap: () {
                              appState.selectHotel(hotel);
                              Navigator.of(context)
                                  .pushNamed(AppRoutes.hotelDetails);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Screen 6: Hotel Details Screen.
class HotelDetailsScreen extends StatelessWidget {
  const HotelDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final hotel = appState.selectedHotel;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const BackScreenHeader(title: 'Hotel details'),
                  IconButton(
                    onPressed: () => appState.toggleFavorite(hotel.id),
                    icon: Icon(
                      appState.isFavorite(hotel.id)
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: appState.isFavorite(hotel.id)
                          ? AppColors.error
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Hero(
                tag: 'hotel_gallery_${hotel.id}',
                child: Container(
                  width: double.infinity,
                  height: 190,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.primaryDark.withValues(alpha: 0.35)
                        : AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                  ),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        color: AppColors.primary.withValues(alpha: 0.6),
                        size: 32,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'HOTEL GALLERY',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                hotel.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              StarRatingRow(
                rating: hotel.rating,
                trailingText: hotel.locationLabel,
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'About this hotel',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                hotel.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Amenities',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.xs,
                children: hotel.amenities
                    .map(
                      (item) => Text(
                        item,
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Cancellation policy',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                hotel.cancellationPolicy,
                style: TextStyle(
                  color: hotel.freeCancellation
                      ? AppColors.success
                      : AppColors.error,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'From ${formatEgp(hotel.nightlyPrice)} / night',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Select room',
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.roomSelection);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Screen 7: Room Selection Screen (`Choose your room`).
class RoomSelectionScreen extends StatelessWidget {
  const RoomSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final hotel = appState.selectedHotel;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackScreenHeader(title: 'Choose your room', subtitle: hotel.name),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: ListView.separated(
                  itemCount: hotel.rooms.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.md),
                  itemBuilder: (_, index) {
                    final room = hotel.rooms[index];
                    return RoomOptionCard(
                      room: room,
                      isSelected: appState.selectedRoom.id == room.id,
                      onTap: () => appState.selectRoom(room),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Continue',
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.bookingCheckout);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Screen 8: Booking Checkout Screen (`Complete your booking`).
class BookingCheckoutScreen extends StatefulWidget {
  const BookingCheckoutScreen({super.key});

  @override
  State<BookingCheckoutScreen> createState() => _BookingCheckoutScreenState();
}

class _BookingCheckoutScreenState extends State<BookingCheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _requestsController = TextEditingController();
  PaymentMethod _paymentMethod = PaymentMethod.payByCard;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _requestsController.dispose();
    super.dispose();
  }

  void _confirmBooking() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AppState>().confirmBooking(
        guestName: _nameController.text.trim(),
        guestEmail: _emailController.text.trim(),
        guestPhone: _phoneController.text.trim(),
        specialRequests: _requestsController.text.trim(),
        paymentMethod: _paymentMethod,
      );
      Navigator.of(context).pushReplacementNamed(AppRoutes.bookingConfirmation);
    }
  }

  @override
  Widget build(BuildContext context) {
    final room = context.watch<AppState>().selectedRoom;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BackScreenHeader(title: 'Complete your booking'),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Guest details',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledTextField(
                  label: 'Full name',
                  hintText: 'Enter your name',
                  controller: _nameController,
                  validator: (v) => (v?.trim().isEmpty ?? true)
                      ? 'Please enter guest full name'
                      : null,
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledTextField(
                  label: 'Email address',
                  hintText: 'name@example.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.isEmpty || !s.contains('@')) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledTextField(
                  label: 'Phone number',
                  hintText: '+20',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (v) => (v?.trim().length ?? 0) < 6
                      ? 'Please enter a valid phone number'
                      : null,
                ),
                const SizedBox(height: AppSpacing.md),
                LabeledTextField(
                  label: 'Special requests',
                  hintText: 'Optional',
                  controller: _requestsController,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Price breakdown',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Room price',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      formatEgp(room.roomPrice),
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Taxes & fees',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      formatEgp(room.taxesAndFees),
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Divider(),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total · all taxes included',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      formatEgp(room.totalPrice),
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Payment method',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                RadioGroup<PaymentMethod>(
                  groupValue: _paymentMethod,
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _paymentMethod = val);
                    }
                  },
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => setState(
                            () => _paymentMethod = PaymentMethod.payByCard,
                          ),
                          child: Row(
                            children: [
                              const Radio<PaymentMethod>(
                                value: PaymentMethod.payByCard,
                                activeColor: AppColors.primary,
                              ),
                              Flexible(
                                child: Text(
                                  'Pay by card',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () => setState(
                            () => _paymentMethod = PaymentMethod.payAtHotel,
                          ),
                          child: Row(
                            children: [
                              const Radio<PaymentMethod>(
                                value: PaymentMethod.payAtHotel,
                                activeColor: AppColors.primary,
                              ),
                              Flexible(
                                child: Text(
                                  'Pay at hotel',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  label: 'Confirm booking',
                  onPressed: _confirmBooking,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Screen 9: Booking Confirmation Screen.
class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final booking = context.watch<AppState>().latestBooking;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StayEaseBrandHeader(),
              const SizedBox(height: AppSpacing.xxl),
              Center(
                child: Container(
                  width: 112,
                  height: 112,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.check_rounded,
                    color: Color(0xFF22E55C),
                    size: 58,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Booking confirmed!',
                style: Theme.of(context).textTheme.displaySmall
                    ?.copyWith(fontSize: 28),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Your stay is booked. A confirmation has been sent to your email.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xl),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BOOKING REFERENCE',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.6,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          booking.referenceCode,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          '${booking.hotel.name} · ${booking.hotel.city}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${booking.dateRangeLabel} · ${booking.nights} nights',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: 'View my bookings',
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.homeSearch,
                    (route) => false,
                    arguments: 1,
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Center(
                child: TextButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('StayEase Support'),
                        content: const Text(
                          'Need help with your booking? Contact support@stayease.app or call +20 800 555 0199.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text(
                    'Need help? Contact StayEase support',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Screen 10: Settings Screen.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showEditProfileDialog(BuildContext context, AppState appState) {
    final nameCtrl = TextEditingController(text: appState.user.fullName);
    final emailCtrl = TextEditingController(text: appState.user.email);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full name'),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email address'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              appState.updateProfile(
                fullName: nameCtrl.text.trim(),
                email: emailCtrl.text.trim(),
              );
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Profile updated')));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showPickerSheet({
    required BuildContext context,
    required String title,
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(ctx).textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),
            ...options.map(
              (opt) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(opt),
                trailing: selected == opt
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () {
                  onSelected(opt);
                  Navigator.of(ctx).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final user = appState.user;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Settings',
                    style: Theme.of(context).textTheme.displaySmall
                        ?.copyWith(fontSize: 28),
                  ),
                  IconButton(
                    tooltip: 'Toggle Light/Dark theme',
                    onPressed: appState.toggleThemeMode,
                    icon: Icon(
                      appState.isDarkMode
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: AppColors.primary,
                            child: Text(
                              user.initials,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.fullName,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Container(
                                      width: 7,
                                      height: 7,
                                      decoration: const BoxDecoration(
                                        color: AppColors.textSecondary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        user.email,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accentLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: AppColors.accent,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  user.tierLabel,
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () =>
                                _showEditProfileDialog(context, appState),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text('Edit profile'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'PREFERENCES',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.7),
              ),
              const SizedBox(height: AppSpacing.sm),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.language_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      title: const Text('Language'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            user.language,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.chevron_right, size: 20),
                        ],
                      ),
                      onTap: () => _showPickerSheet(
                        context: context,
                        title: 'Select language',
                        options: const ['English', 'Arabic'],
                        selected: user.language,
                        onSelected: (val) =>
                            appState.updateProfile(language: val),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.attach_money_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      title: const Text('Currency'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            user.currency,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.chevron_right, size: 20),
                        ],
                      ),
                      onTap: () => _showPickerSheet(
                        context: context,
                        title: 'Select currency',
                        options: const ['EGP', 'USD', 'EUR'],
                        selected: user.currency,
                        onSelected: (val) =>
                            appState.updateProfile(currency: val),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'NOTIFICATIONS',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.7),
              ),
              const SizedBox(height: AppSpacing.sm),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Booking updates'),
                      subtitle: const Text(
                        'Confirmations, changes and check-in details',
                      ),
                      activeThumbColor: Colors.white,
                      activeTrackColor: AppColors.primary,
                      value: user.bookingUpdates,
                      onChanged: (val) =>
                          appState.updateProfile(bookingUpdates: val),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Price drop alerts'),
                      subtitle: const Text('When a saved hotel gets cheaper'),
                      activeThumbColor: Colors.white,
                      activeTrackColor: AppColors.primary,
                      value: user.priceDropAlerts,
                      onChanged: (val) =>
                          appState.updateProfile(priceDropAlerts: val),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Offers & promotions'),
                      subtitle: const Text('Deals and member-only discounts'),
                      activeThumbColor: Colors.white,
                      activeTrackColor: AppColors.primary,
                      value: user.offersAndPromotions,
                      onChanged: (val) =>
                          appState.updateProfile(offersAndPromotions: val),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'ACCOUNT',
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.7),
              ),
              const SizedBox(height: AppSpacing.sm),
              Card(
                child: ListTile(
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  title: const Text('Personal information'),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (ctx) => Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personal information',
                              style: Theme.of(ctx).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text('Name: ${user.fullName}'),
                            const SizedBox(height: AppSpacing.xs),
                            Text('Email: ${user.email}'),
                            const SizedBox(height: AppSpacing.xs),
                            Text('Phone: ${user.phone}'),
                            const SizedBox(height: AppSpacing.lg),
                            SecondaryButton(
                              label: 'Sign out',
                              onPressed: () {
                                appState.signOut();
                                Navigator.of(ctx).pop();
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.login,
                                  (route) => false,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: StayEaseBottomNav(
        currentIndex: 3,
        onTap: (index) {
          if (index != 3) {
            Navigator.of(context)
                .pushReplacementNamed(AppRoutes.homeSearch, arguments: index);
          }
        },
      ),
    );
  }
}
