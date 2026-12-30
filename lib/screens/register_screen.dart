import 'package:material_ui/material_ui.dart';
import '../context/auth_context.dart';
import '../theme/theme.dart';
import '../utils/validation.dart';
import '../widgets/scamora_primary_button.dart';
import '../widgets/scamora_text_field.dart';
import 'login_screen.dart';

/// Keyboard-friendly RegisterScreen reusing shared Scamora input and button components.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    this.authContext,
    this.onLoginPressed,
    this.onRegisterSuccess,
  });

  final AuthContext? authContext;
  final VoidCallback? onLoginPressed;
  final void Function(String name, String email)? onRegisterSuccess;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedTerms = false;
  bool _isSubmitting = false;
  String? _termsError;
  String? _authError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _showFeedback(
    String message, {
    Color borderColor = ScamoraColors.neonCyan,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: ScamoraColors.deepNavy,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: ScamoraRadius.button,
          side: BorderSide(color: borderColor, width: 1),
        ),
        content: Text(
          message,
          style: ScamoraTypography.bodyMedium.copyWith(color: ScamoraColors.white),
        ),
      ),
    );
  }

  Future<void> _handleRegister() async {
    FocusScope.of(context).unfocus();
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (!_acceptedTerms) {
      setState(() {
        _termsError = 'Please accept the Terms and Conditions to continue.';
      });
    } else if (_termsError != null) {
      setState(() {
        _termsError = null;
      });
    }

    if (!isFormValid || !_acceptedTerms) {
      return;
    }

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (widget.authContext != null) {
      setState(() {
        _isSubmitting = true;
        _authError = null;
      });
      final result = await widget.authContext!.register(
        name: name,
        email: email,
        password: password,
      );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _authError = result.success ? null : result.errorMessage;
      });
      if (result.success) {
        widget.onRegisterSuccess?.call(name, email);
      }
      return;
    }

    if (widget.onRegisterSuccess != null) {
      widget.onRegisterSuccess!(name, email);
    } else {
      _showFeedback(
        'Account created for $name',
        borderColor: ScamoraColors.emeraldGreen,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: ScamoraColors.midnightBlack,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            color: ScamoraColors.white,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: Stack(
          children: [
            Positioned(
              top: -100,
              left: -80,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ScamoraColors.emeraldGreen.withValues(alpha: 0.16),
                      ScamoraColors.midnightBlack.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.symmetric(
                  horizontal: ScamoraSpacing.lg,
                  vertical: ScamoraSpacing.md,
                ),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Brand header
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(ScamoraSpacing.sm + 2),
                            decoration: BoxDecoration(
                              color: ScamoraColors.deepNavy,
                              borderRadius: ScamoraRadius.button,
                              border: Border.all(
                                color: ScamoraColors.neonCyan.withValues(alpha: 0.6),
                              ),
                              boxShadow: ScamoraShadows.cyanGlow,
                            ),
                            child: const Icon(
                              Icons.person_add_alt_1_outlined,
                              color: ScamoraColors.emeraldGreen,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: ScamoraSpacing.md),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'SCAMORA',
                                style: ScamoraTypography.labelMedium.copyWith(
                                  letterSpacing: 3.0,
                                  color: ScamoraColors.neonCyan,
                                ),
                              ),
                              Text(
                                'Create Account',
                                style: ScamoraTypography.headlineLarge,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: ScamoraSpacing.sm),
                      Text(
                        'Join Scamora to build your legal awareness and stay protected against scams.',
                        style: ScamoraTypography.bodyMedium,
                      ),
                      const SizedBox(height: ScamoraSpacing.xl),

                      // Card container for form fields
                      Container(
                        padding: const EdgeInsets.all(ScamoraSpacing.lg),
                        decoration: BoxDecoration(
                          color: ScamoraColors.deepNavy.withValues(alpha: 0.85),
                          borderRadius: ScamoraRadius.card,
                          border: Border.all(color: ScamoraColors.borderSubtle),
                          boxShadow: ScamoraShadows.md,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ScamoraTextField(
                              label: 'Name',
                              controller: _nameController,
                              focusNode: _nameFocusNode,
                              hintText: 'Your full name',
                              prefixIcon: Icons.person_outline,
                              keyboardType: TextInputType.name,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.name],
                              validator: ScamoraValidation.validateName,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).requestFocus(_emailFocusNode);
                              },
                            ),
                            const SizedBox(height: ScamoraSpacing.lg),

                            ScamoraTextField(
                              label: 'Email',
                              controller: _emailController,
                              focusNode: _emailFocusNode,
                              hintText: 'you@example.com',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.email],
                              validator: ScamoraValidation.validateEmail,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).requestFocus(_passwordFocusNode);
                              },
                            ),
                            const SizedBox(height: ScamoraSpacing.lg),

                            ScamoraTextField(
                              label: 'Password',
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              hintText: 'Create a password',
                              prefixIcon: Icons.lock_outline,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.newPassword],
                              validator: ScamoraValidation.validatePassword,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context)
                                    .requestFocus(_confirmPasswordFocusNode);
                              },
                              suffixIcon: IconButton(
                                tooltip: _obscurePassword
                                    ? 'Show password'
                                    : 'Hide password',
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: ScamoraColors.textSecondary,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: ScamoraSpacing.lg),

                            ScamoraTextField(
                              label: 'Confirm Password',
                              controller: _confirmPasswordController,
                              focusNode: _confirmPasswordFocusNode,
                              hintText: 'Re-enter your password',
                              prefixIcon: Icons.lock_reset_outlined,
                              obscureText: _obscureConfirmPassword,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.newPassword],
                              validator: (value) =>
                                  ScamoraValidation.validateConfirmPassword(
                                    value,
                                    _passwordController.text,
                                  ),
                              onFieldSubmitted: (_) => _handleRegister(),
                              suffixIcon: IconButton(
                                tooltip: _obscureConfirmPassword
                                    ? 'Show confirm password'
                                    : 'Hide confirm password',
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: ScamoraColors.textSecondary,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscureConfirmPassword =
                                        !_obscureConfirmPassword;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: ScamoraSpacing.md),

                            // Terms and Conditions checkbox
                            InkWell(
                              borderRadius: ScamoraRadius.button,
                              onTap: () {
                                setState(() {
                                  _acceptedTerms = !_acceptedTerms;
                                  if (_acceptedTerms) {
                                    _termsError = null;
                                  }
                                });
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: Checkbox(
                                      value: _acceptedTerms,
                                      activeColor: ScamoraColors.emeraldGreen,
                                      checkColor: ScamoraColors.midnightBlack,
                                      side: const BorderSide(
                                        color: ScamoraColors.skyBlue,
                                        width: 1.5,
                                      ),
                                      onChanged: (value) {
                                        setState(() {
                                          _acceptedTerms = value ?? false;
                                          if (_acceptedTerms) {
                                            _termsError = null;
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: ScamoraSpacing.sm),
                                  Expanded(
                                    child: Text(
                                      'I agree to the Terms and Conditions',
                                      style: ScamoraTypography.bodyMedium.copyWith(
                                        color: ScamoraColors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_termsError != null) ...[
                              const SizedBox(height: ScamoraSpacing.xs),
                              Text(
                                _termsError!,
                                style: ScamoraTypography.bodySmall.copyWith(
                                  color: ScamoraColors.dangerRed,
                                ),
                              ),
                            ],
                            if (_authError != null) ...[
                              const SizedBox(height: ScamoraSpacing.md),
                              Container(
                                padding: const EdgeInsets.all(ScamoraSpacing.sm + 4),
                                decoration: BoxDecoration(
                                  color: ScamoraColors.dangerRed.withValues(alpha: 0.12),
                                  borderRadius: ScamoraRadius.button,
                                  border: Border.all(
                                    color: ScamoraColors.dangerRed,
                                  ),
                                ),
                                child: Text(
                                  _authError!,
                                  style: ScamoraTypography.bodySmall.copyWith(
                                    color: ScamoraColors.dangerRed,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: ScamoraSpacing.lg),

                            // Register button
                            ScamoraPrimaryButton(
                              label: _isSubmitting ? 'Creating account...' : 'Register',
                              onPressed: _isSubmitting ? null : _handleRegister,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.xl),

                      // Login link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: ScamoraTypography.bodyMedium,
                          ),
                          TextButton(
                            onPressed:
                                widget.onLoginPressed ??
                                () {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const LoginScreen(),
                                    ),
                                  );
                                },
                            child: Text(
                              'Login',
                              style: ScamoraTypography.labelLarge.copyWith(
                                color: ScamoraColors.neonCyan,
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
          ],
        ),
      ),
    );
  }
}
