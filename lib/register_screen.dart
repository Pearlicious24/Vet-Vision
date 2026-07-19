import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/animated_scale_button.dart';
import '../widgets/brand_logo.dart';
import '../widgets/custom_dropdown_field.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/labeled_checkbox.dart';
import '../widgets/staggered_fade_slide.dart';

const double kLandscapeBreakpoint = 900;

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  // Personal information
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dobController = TextEditingController();
  final _contactController = TextEditingController();
  final _addressController = TextEditingController();
  String? _gender;
  bool _agreeTerms = false;
  bool _consentData = false;

  // Account credentials
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isSubmitting = false;
  bool _isCloseButtonHovered = false;
  bool _isCloseButtonPressed = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dobController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _req(String? v, [String label = 'This field']) {
    if (v == null || v.trim().isEmpty) return '$label is required';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
    if (!emailRegex.hasMatch(value.trim())) return 'Enter a valid email';
    return null;
  }

  String? _validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) return 'Username is required';
    if (value.trim().length < 3 || value.trim().length > 20) {
      return '3-20 characters, letters, numbers, underscores only';
    }
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(value.trim())) return 'Letters, numbers, underscores only';
    return null;
  }

  String? _validateContact(String? value) {
    if (value == null || value.trim().isEmpty) return 'Contact number is required';
    final phoneRegex = RegExp(r'^09\d{9}$');
    if (!phoneRegex.hasMatch(value.trim())) return '11 digits starting with 09';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Min. 8 characters';
    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasNumber = value.contains(RegExp(r'[0-9]'));
    final hasSymbol = value.contains(RegExp(r'[!@#\$&*~%^()\-_=+.,]'));
    if (!hasUpper || !hasNumber || !hasSymbol) {
      return '1 uppercase, 1 number, 1 symbol required';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 25),
      firstDate: DateTime(1900),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      _dobController.text = '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/${picked.year}';
    }
  }

  Future<void> _handleRegister() async {
    final formValid = _formKey.currentState!.validate();
    if (!formValid || !_agreeTerms || !_consentData) {
      if (!_agreeTerms || !_consentData) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please agree to both checkboxes to continue')),
        );
      }
      return;
    }
    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Admin account created (demo)')),
    );
  }

  void _goToLogin() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWide = constraints.maxWidth >= kLandscapeBreakpoint;
            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: isWide ? 24 : 16, vertical: 24),
                child: Container(
                  width: isWide ? 980 : double.infinity,
                  padding: EdgeInsets.all(isWide ? 44 : 24),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.primary, width: 1.4),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 24,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Form(key: _formKey, child: _buildContent(isWide: isWide)),
                      Positioned(top: 0, right: 0, child: _buildCloseButton()),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCloseButton() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isCloseButtonHovered = true),
      onExit: (_) => setState(() => _isCloseButtonHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isCloseButtonPressed = true),
        onTapUp: (_) => setState(() => _isCloseButtonPressed = false),
        onTapCancel: () => setState(() => _isCloseButtonPressed = false),
        child: AnimatedScaleButton(
          onTap: _goToLogin,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _isCloseButtonPressed || _isCloseButtonHovered
                  ? AppColors.accentSoft
                  : AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: _isCloseButtonPressed || _isCloseButtonHovered
                    ? AppColors.primary
                    : AppColors.border,
              ),
            ),
            child: Icon(
              Icons.close_rounded,
              size: 18,
              color: _isCloseButtonPressed || _isCloseButtonHovered
                  ? AppColors.primary
                  : AppColors.textDark,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent({required bool isWide}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Center(child: BrandLogo()),
        const SizedBox(height: 26),
        Text('Create an admin account',
            style: isWide ? AppTextStyles.heading : AppTextStyles.headingMobile),
        const SizedBox(height: 6),
        const Text(
          'Fill in all required fields to register as a system administrator',
          style: AppTextStyles.subtitle,
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.accentSoft,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              const Text('Admin — Full access',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ],
          ),
        ),
        const SizedBox(height: 28),
        if (isWide)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _personalInfoSection()),
                const SizedBox(width: 40),
                Expanded(child: _accountCredentialsSection(isWide: true)),
              ],
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _personalInfoSection(),
              const SizedBox(height: 30),
              _accountCredentialsSection(isWide: false),
            ],
          ),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textGray,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 8),
        const Divider(color: AppColors.border, height: 1),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _personalInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('PERSONAL INFORMATION'),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 60),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: CustomTextField(
                  label: 'First name',
                  hint: 'e.g. Maria',
                  controller: _firstNameController,
                  validator: (v) => _req(v, 'First name'),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: CustomTextField(
                  label: 'Last name',
                  hint: 'e.g. Santos',
                  controller: _lastNameController,
                  validator: (v) => _req(v, 'Last name'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 100),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: CustomTextField(
                  label: 'Date of birth',
                  hint: 'dd/mm/yyyy',
                  controller: _dobController,
                  readOnly: true,
                  onTap: _pickDate,
                  suffixIcon: Icons.calendar_today_outlined,
                  validator: (v) => _req(v, 'Date of birth'),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: CustomDropdownField(
                  label: 'Gender',
                  hint: 'Select...',
                  value: _gender,
                  items: const ['Male', 'Female', 'Other', 'Prefer not to say'],
                  onChanged: (v) => setState(() => _gender = v),
                  validator: (v) => _req(v, 'Gender'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 140),
          child: CustomTextField(
            label: 'Contact number',
            hint: 'e.g. 09171234567',
            controller: _contactController,
            keyboardType: TextInputType.phone,
            validator: _validateContact,
            helperText: 'Philippine mobile number — 11 digits starting with 09',
          ),
        ),
        const SizedBox(height: 16),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 180),
          child: CustomTextField(
            label: 'Home address',
            hint: 'e.g. 12 Rizal St., Ibaan, Batangas',
            controller: _addressController,
            validator: (v) => _req(v, 'Home address'),
            textInputAction: TextInputAction.done,
          ),
        ),
        const SizedBox(height: 20),
        LabeledCheckbox(
          value: _agreeTerms,
          onChanged: (v) => setState(() => _agreeTerms = v),
          richLabel: const [
            TextSpan(text: 'I agree to the '),
            TextSpan(text: 'Terms of Service', style: AppTextStyles.link),
            TextSpan(text: ' and '),
            TextSpan(text: 'Privacy Policy', style: AppTextStyles.link),
            TextSpan(text: ' of Vet Vision.'),
          ],
        ),
        const SizedBox(height: 14),
        LabeledCheckbox(
          value: _consentData,
          onChanged: (v) => setState(() => _consentData = v),
          label: 'I consent to the collection and processing of my personal '
              'data for system administration purposes.',
        ),
      ],
    );
  }

  Widget _accountCredentialsSection({required bool isWide}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('ACCOUNT CREDENTIALS'),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 220),
          child: CustomTextField(
            label: 'Email address',
            hint: 'e.g. maria.santos@ecovet.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: _validateEmail,
          ),
        ),
        const SizedBox(height: 16),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 260),
          child: CustomTextField(
            label: 'Username',
            hint: 'e.g. maria_admin',
            controller: _usernameController,
            validator: _validateUsername,
            helperText: '3-20 characters, letters, numbers, and underscores only',
          ),
        ),
        const SizedBox(height: 16),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 300),
          child: CustomTextField(
            label: 'Password',
            hint: 'Create a strong password',
            controller: _passwordController,
            obscureText: true,
            validator: _validatePassword,
            helperText: 'Min. 8 characters, 1 uppercase, 1 number, 1 symbol',
          ),
        ),
        const SizedBox(height: 16),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 340),
          child: CustomTextField(
            label: 'Confirm password',
            hint: 'Re-enter your password',
            controller: _confirmPasswordController,
            obscureText: true,
            validator: _validateConfirmPassword,
            textInputAction: TextInputAction.done,
          ),
        ),
        SizedBox(height: isWide ? 34 : 26),
        StaggeredFadeSlide(
          delay: const Duration(milliseconds: 380),
          child: AnimatedScaleButton(
            onTap: _isSubmitting ? null : _handleRegister,
            child: Container(
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.2, color: AppColors.white),
                    )
                  : const Text('Create admin account', style: AppTextStyles.buttonLabel),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Already have an account? ', style: AppTextStyles.footerText),
              AnimatedScaleButton(
                onTap: _goToLogin,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Text('Sign in', style: AppTextStyles.link),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}