import 'package:material_ui/material_ui.dart';

import '../models/user_account.dart';
import '../providers/auth_controller.dart';
import '../theme/app_tokens.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.authController});

  final AuthController authController;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isSubmitting = false;
  bool _submittedOnce = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _submittedOnce = true;
      _errorMessage = null;
      _successMessage = null;
    });

    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      setState(() {
        _errorMessage = 'Please enter a valid email and password.';
      });
      return;
    }

    setState(() => _isSubmitting = true);
    final result = await widget.authController.signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      if (result.success) {
        _successMessage = result.message;
        _errorMessage = null;
        _passwordController.clear();
        _submittedOnce = false;
      } else {
        _errorMessage = result.message;
        _successMessage = null;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.message),
        backgroundColor: result.success
            ? AppTokens.success
            : Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Sign In'),
      ),
      body: ListenableBuilder(
        listenable: widget.authController,
        builder: (context, _) {
          final currentUser = widget.authController.currentUser;

          return ResponsiveContent(
            child: ListView(
              padding: EdgeInsets.fromLTRB(hPad, AppTokens.s8, hPad, AppTokens.s28),
              children: [
                if (_successMessage != null) ...[
                  _AuthBanner(
                    icon: Icons.check_circle_rounded,
                    message: _successMessage!,
                    color: AppTokens.success,
                  ),
                  const SizedBox(height: AppTokens.s16),
                ],
                if (_errorMessage != null) ...[
                  _AuthBanner(
                    icon: Icons.error_outline_rounded,
                    message: _errorMessage!,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: AppTokens.s16),
                ],
                if (currentUser != null)
                  _SignedInCard(
                    user: currentUser,
                    onSignOut: () async {
                      await widget.authController.signOut();
                      if (!mounted) return;
                      setState(() {
                        _successMessage = null;
                        _errorMessage = null;
                      });
                    },
                  )
                else
                  _buildLoginForm(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoginForm(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locked = widget.authController.isLockedOut;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.s20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppTokens.r14),
                  ),
                  child: Icon(
                    Icons.lock_person_rounded,
                    color: scheme.onPrimaryContainer,
                    size: 24,
                  ),
                ),
                const SizedBox(height: AppTokens.s12),
                Text('Welcome Back', style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  'Sign in with your registered email and password to access your local WorkTerms profile.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppTokens.s16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.s20),
            child: Form(
              key: _formKey,
              autovalidateMode: _submittedOnce
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    key: const Key('login_email_field'),
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    validator: RegistrationValidators.validateEmail,
                    decoration: const InputDecoration(
                      labelText: 'Email Address',
                      hintText: 'name@example.com',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: AppTokens.s16),
                  TextFormField(
                    key: const Key('login_password_field'),
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    validator: RegistrationValidators.validateLoginPassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter your password',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                        onPressed: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTokens.s24),
                  FilledButton.icon(
                    key: const Key('login_submit_button'),
                    onPressed: (_isSubmitting || locked) ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.login_rounded),
                    label: Text(
                      locked
                          ? 'Temporarily locked'
                          : _isSubmitting
                              ? 'Signing in...'
                              : 'Sign In',
                    ),
                  ),
                  const SizedBox(height: AppTokens.s12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          'New to WorkTerms?',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => RegisterScreen(
                                authController: widget.authController,
                              ),
                            ),
                          );
                        },
                        child: const Text('Create an account'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppTokens.s12),
        Text(
          'Credentials are checked locally using a salted digest and never stored in plain text.',
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _AuthBanner extends StatelessWidget {
  const _AuthBanner({
    required this.icon,
    required this.message,
    required this.color,
  });

  final IconData icon;
  final String message;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTokens.s12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppTokens.r14),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppTokens.s10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignedInCard extends StatelessWidget {
  const _SignedInCard({
    required this.user,
    required this.onSignOut,
  });

  final UserAccount user;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final initial = user.name.trim().isNotEmpty ? user.name.trim()[0].toUpperCase() : '?';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.s24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: scheme.primaryContainer,
              child: Text(
                initial,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s12),
            Text(user.name, style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              user.email,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppTokens.s16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTokens.success.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(AppTokens.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified_user_rounded, size: 16, color: AppTokens.success),
                  const SizedBox(width: 6),
                  Text(
                    'Signed In',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppTokens.success,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.s20),
            OutlinedButton.icon(
              onPressed: onSignOut,
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text('Sign Out'),
            ),
          ],
        ),
      ),
    );
  }
}
