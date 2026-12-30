import 'package:material_ui/material_ui.dart';
import '../context/auth_context.dart';
import '../theme/theme.dart';
import '../utils/validation.dart';
import '../widgets/scamora_primary_button.dart';
import '../widgets/scamora_text_field.dart';
import 'register_screen.dart';

/// Keyboard-friendly LoginScreen visually consistent with the Scamora dark theme.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.authContext,
    this.onRegisterPressed,
    this.onLoginSuccess,
  });

  final AuthContext? authContext;
  final VoidCallback? onRegisterPressed;
  final void Function(String email, bool rememberMe)? onLoginSuccess;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _isSubmitting = false;
  String? _authError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _showFeedback(String message, {Color borderColor = ScamoraColors.neonCyan}) {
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

  Future<void> _handleLogin() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (widget.authContext != null) {
      setState(() {
        _isSubmitting = true;
        _authError = null;
      });
      final result = await widget.authContext!.login(
        email: email,
        password: password,
        rememberMe: _rememberMe,
      );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _authError = result.success ? null : result.errorMessage;
      });
      if (result.success) {
        widget.onLoginSuccess?.call(email, _rememberMe);
      }
      return;
    }

    if (widget.onLoginSuccess != null) {
      widget.onLoginSuccess!(email, _rememberMe);
    } else {
      _showFeedback(
        'Signed in as $email',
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
              right: -80,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ScamoraColors.neonCyan.withValues(alpha: 0.16),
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
                              Icons.shield_outlined,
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
                                'Welcome Back',
                                style: ScamoraTypography.headlineLarge,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: ScamoraSpacing.sm),
                      Text(
                        'Sign in to continue your scam awareness and legal protection journey.',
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
                              hintText: 'Enter your password',
                              prefixIcon: Icons.lock_outline,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.password],
                              validator: ScamoraValidation.validatePassword,
                              onFieldSubmitted: (_) => _handleLogin(),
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
                            const SizedBox(height: ScamoraSpacing.md),

                            // Remember me & Forgot password row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  borderRadius: ScamoraRadius.button,
                                  onTap: () {
                                    setState(() {
                                      _rememberMe = !_rememberMe;
                                    });
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: Checkbox(
                                          value: _rememberMe,
                                          activeColor: ScamoraColors.emeraldGreen,
                                          checkColor: ScamoraColors.midnightBlack,
                                          side: const BorderSide(
                                            color: ScamoraColors.skyBlue,
                                            width: 1.5,
                                          ),
                                          onChanged: (value) {
                                            setState(() {
                                              _rememberMe = value ?? false;
                                            });
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: ScamoraSpacing.sm),
                                      Text(
                                        'Remember me',
                                        style: ScamoraTypography.bodyMedium.copyWith(
                                          color: ScamoraColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    _showFeedback(
                                      'Password reset link will be sent to your email.',
                                    );
                                  },
                                  child: Text(
                                    'Forgot password?',
                                    style: ScamoraTypography.labelLarge.copyWith(
                                      color: ScamoraColors.neonCyan,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: ScamoraSpacing.lg),

                            if (_authError != null) ...[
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
                              const SizedBox(height: ScamoraSpacing.md),
                            ],

                            // Login button
                            ScamoraPrimaryButton(
                              label: _isSubmitting ? 'Signing in...' : 'Login',
                              onPressed: _isSubmitting ? null : _handleLogin,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.xl),

                      // Register link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: ScamoraTypography.bodyMedium,
                          ),
                          TextButton(
                            onPressed:
                                widget.onRegisterPressed ??
                                () {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const RegisterScreen(),
                                    ),
                                  );
                                },
                            child: Text(
                              'Register',
                              style: ScamoraTypography.labelLarge.copyWith(
                                color: ScamoraColors.emeraldGreen,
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
