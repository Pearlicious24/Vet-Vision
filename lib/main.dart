import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 1. I-import ang provider package
import 'package:vet_vision/dashboard.dart';
import 'theme/app_colors.dart';
import 'theme/app_text_styles.dart';
import 'widgets/animated_scale_button.dart';
import 'widgets/custom_text_field.dart';
import 'widgets/labeled_checkbox.dart';
import 'widgets/staggered_fade_slide.dart';
import 'utils/page_transitions.dart';
import 'register_screen.dart';

// 2. I-import ang iyong mga providers (ayusin ang path kung iba ang pangalan ng folders mo)
import 'providers/auth_provider.dart'; 
import 'providers/product_provider.dart'; 

void main() {
  runApp(
    // 3. Ibalot ang app sa MultiProvider para ma-access ng kahit anong screen ang data
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: const VetVisionApp(),
    ),
  );
}

class VetVisionApp extends StatelessWidget {
  const VetVisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vet Vision | Admin Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: AppColors.primary,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

const double kLandscapeBreakpoint = 900;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// ... Ang natitirang bahagi ng iyong LoginScreen code (walang kailangang baguhin sa baba)

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _rememberMe = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password is required';
    }
    return null;
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
    });

    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    // Go to the authenticated shell (sidebar + top bar + Overview),
    // not the bare OverviewPage — and clear the back stack so the
    // hardware/OS back button can't return to the login form.
    Navigator.pushAndRemoveUntil(
      context,
      SlideFadeRoute(
        page: AdminDashboard(),
        fromRight: true,
      ),
      (route) => false,
    );
  }

  void _goToRegister() {
    Navigator.push(
      context,
      SlideFadeRoute(
        page: const RegisterScreen(),
        fromRight: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWide =
                constraints.maxWidth >= kLandscapeBreakpoint;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 24 : 16,
                  vertical: 24,
                ),
                child: Container(
                  width: isWide ? 560 : double.infinity,
                  padding: EdgeInsets.all(isWide ? 44 : 24),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: AppColors.primary,
                      width: 1.4,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: _buildForm(isWide),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildForm(bool isWide) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset(
              'assets/Vet Vision Logo.png',
              height: 40,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(height: 40);
              },
            ),
          ),
          const SizedBox(height: 28),

          Text(
            'Welcome back',
            style: isWide
                ? AppTextStyles.heading
                : AppTextStyles.headingMobile,
          ),

          const SizedBox(height: 6),

          const Text(
            'Sign in to your account to continue',
            style: AppTextStyles.subtitle,
          ),

          const SizedBox(height: 26),

          StaggeredFadeSlide(
            delay: const Duration(milliseconds: 60),
            child: CustomTextField(
              label: 'Username / Email',
              hint: 'e.g. admin@ecovet.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: _validateEmail,
              required: false,
            ),
          ),

          const SizedBox(height: 16),

          StaggeredFadeSlide(
            delay: const Duration(milliseconds: 130),
            child: CustomTextField(
              label: 'Password',
              hint: 'Enter your password',
              controller: _passwordController,
              obscureText: true,
              validator: _validatePassword,
              required: false,
              textInputAction: TextInputAction.done,
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              LabeledCheckbox(
                value: _rememberMe,
                onChanged: (value) {
                  setState(() {
                    _rememberMe = value;
                  });
                },
                label: 'Remember me',
              ),
              const Spacer(),
              AnimatedScaleButton(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Forgot Password clicked'),
                    ),
                  );
                },
                child: const Text(
                  'Forgot Password?',
                  style: AppTextStyles.link,
                ),
              ),
            ],
          ),

          const SizedBox(height: 26),

          Row(
            children: [
              Expanded(
                child: AnimatedScaleButton(
                  onTap: _isSubmitting ? null : _handleLogin,
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Login',
                            style: AppTextStyles.buttonLabel,
                          ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: AnimatedScaleButton(
                  onTap: _goToRegister,
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 1.4,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Sign up',
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}