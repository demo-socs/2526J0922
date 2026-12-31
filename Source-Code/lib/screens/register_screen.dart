import 'package:material_ui/material_ui.dart';

import '../models/user_account.dart';
import '../providers/auth_controller.dart';
import '../theme/app_tokens.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.authController});

  final AuthController authController;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;
  bool _submittedOnce = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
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
        _errorMessage = 'Please fix the highlighted fields and try again.';
      });
      return;
    }

    setState(() => _isSubmitting = true);
    final result = await widget.authController.register(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      if (result.success) {
        _successMessage = result.message;
        _errorMessage = null;
        _nameController.clear();
        _emailController.clear();
        _passwordController.clear();
        _confirmController.clear();
        _submittedOnce = false;
      } else {
        _errorMessage = result.message;
        _successMessage = null;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.message),
        backgroundColor: result.success ? AppTokens.success : Theme.of(context).colorScheme.error,
      ),
    );
  }

  Color _strengthColor(PasswordStrength strength) => switch (strength) {
        PasswordStrength.weak => const Color(0xFFC53030),
        PasswordStrength.fair => AppTokens.warning,
        PasswordStrength.strong => AppTokens.success,
      };

  @override
  Widget build(BuildContext context) {
    final hPad = AppTokens.horizontalPadding(context);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad,
        title: const Text('Create Account'),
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
                  _FeedbackBanner(
                    icon: Icons.check_circle_rounded,
                    message: _successMessage!,
                    color: AppTokens.success,
                  ),
                  const SizedBox(height: AppTokens.s16),
                ],
                if (_errorMessage != null) ...[
                  _FeedbackBanner(
                    icon: Icons.error_outline_rounded,
                    message: _errorMessage!,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: AppTokens.s16),
                ],
                if (currentUser != null)
                  _RegisteredProfileCard(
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
                  _buildForm(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final strength = RegistrationValidators.passwordStrength(_passwordController.text);
    final strengthColor = _strengthColor(strength);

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
                    Icons.person_add_alt_1_rounded,
                    color: scheme.onPrimaryContainer,
                    size: 24,
                  ),
                ),
                const SizedBox(height: AppTokens.s12),
                Text(
                  'Register for WorkTerms',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Create a local learner profile to personalize your glossary study experience.',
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
                    key: const Key('register_name_field'),
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    validator: RegistrationValidators.validateName,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter your full name',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: AppTokens.s16),
                  TextFormField(
                    key: const Key('register_email_field'),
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
                    key: const Key('register_password_field'),
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.next,
                    onChanged: (_) => setState(() {}),
                    validator: RegistrationValidators.validatePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'At least 8 chars, letter & number',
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
                  if (_passwordController.text.isNotEmpty) ...[
                    const SizedBox(height: AppTokens.s8),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(AppTokens.pill),
                            child: LinearProgressIndicator(
                              value: strength.score,
                              minHeight: 5,
                              backgroundColor: scheme.surfaceContainerHighest,
                              valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTokens.s10),
                        Text(
                          strength.label,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: strengthColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppTokens.s16),
                  TextFormField(
                    key: const Key('register_confirm_field'),
                    controller: _confirmController,
                    obscureText: _obscureConfirm,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (value) => RegistrationValidators.validateConfirmPassword(
                      value,
                      _passwordController.text,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      hintText: 'Re-enter your password',
                      prefixIcon: const Icon(Icons.lock_reset_rounded),
                      suffixIcon: IconButton(
                        tooltip: _obscureConfirm ? 'Show password' : 'Hide password',
                        onPressed: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                        icon: Icon(
                          _obscureConfirm
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTokens.s24),
                  FilledButton.icon(
                    key: const Key('register_submit_button'),
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_rounded),
                    label: Text(_isSubmitting ? 'Creating account...' : 'Create Account'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppTokens.s12),
        Text(
          'Your account is stored locally on this device for offline study.',
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({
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

class _RegisteredProfileCard extends StatelessWidget {
  const _RegisteredProfileCard({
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
                  const Icon(Icons.verified_rounded, size: 16, color: AppTokens.success),
                  const SizedBox(width: 6),
                  Text(
                    'Registered Profile',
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
              label: const Text('Register Another Account'),
            ),
          ],
        ),
      ),
    );
  }
}
