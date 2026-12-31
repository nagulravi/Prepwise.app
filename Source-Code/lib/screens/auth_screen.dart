import 'package:material_ui/material_ui.dart';

import '../providers/prepwise_controller.dart';
import '../theme/app_theme.dart';

enum AuthMode { login, register }

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.controller,
    this.initialMode = AuthMode.login,
  });

  final PrepwiseController controller;
  final AuthMode initialMode;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  late AuthMode _mode;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _submitted = false;
  bool _isBusy = false;
  String? _errorMessage;

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _letterRegex = RegExp(r'[A-Za-z]');
  static final RegExp _digitRegex = RegExp(r'\d');

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _switchMode(AuthMode mode) {
    if (_mode == mode) return;
    setState(() {
      _mode = mode;
      _errorMessage = null;
      _submitted = false;
      _formKey.currentState?.reset();
    });
  }

  double _passwordStrength(String value) {
    if (value.isEmpty) return 0;
    var score = 0.0;
    if (value.length >= 8) score += 0.35;
    if (_letterRegex.hasMatch(value)) score += 0.25;
    if (_digitRegex.hasMatch(value)) score += 0.2;
    if (value.length >= 12 || RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score += 0.2;
    return score.clamp(0.0, 1.0);
  }

  String _strengthLabel(double score) {
    if (score >= 0.85) return 'Strong password';
    if (score >= 0.55) return 'Medium strength';
    return 'Weak password';
  }

  Color _strengthColor(double score) {
    if (score >= 0.85) return AppTheme.successGreen;
    if (score >= 0.55) return AppTheme.accentAmber;
    return AppTheme.accentRose;
  }

  String? _validateName(String? value) {
    if (_mode != AuthMode.register) return null;
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your full name';
    if (trimmed.length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  String? _validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your email address';
    if (!_emailRegex.hasMatch(trimmed)) return 'Enter a valid email (e.g. name@example.com)';
    return null;
  }

  String? _validatePassword(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please enter your password';
    if (_mode == AuthMode.register) {
      if (raw.length < 8) return 'Password must be at least 8 characters';
      if (!_letterRegex.hasMatch(raw) || !_digitRegex.hasMatch(raw)) {
        return 'Include both letters and numbers';
      }
    } else if (raw.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (_mode != AuthMode.register) return null;
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please confirm your password';
    if (raw != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  Future<void> _submit() async {
    setState(() {
      _submitted = true;
      _errorMessage = null;
    });
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isBusy = true);
    final result = _mode == AuthMode.register
        ? await widget.controller.registerUser(
            name: _nameController.text,
            email: _emailController.text,
            password: _passwordController.text,
          )
        : await widget.controller.loginUser(
            email: _emailController.text,
            password: _passwordController.text,
          );

    if (!mounted) return;
    setState(() => _isBusy = false);

    if (!result.success) {
      setState(() => _errorMessage = result.errorMessage);
      return;
    }

    final actionText = _mode == AuthMode.register
        ? 'Account created! Welcome, ${widget.controller.currentUser?.firstName ?? 'Learner'}.'
        : 'Welcome back, ${widget.controller.currentUser?.firstName ?? 'Learner'}!';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(actionText)));
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isRegister = _mode == AuthMode.register;
    final strength = _passwordStrength(_passwordController.text);

    return Scaffold(
      appBar: AppBar(
        title: Text(isRegister ? 'Create Account' : 'Sign In'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [colors.primary, const Color(0xFF0D9488)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 32),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    isRegister ? 'Join Prepwise' : 'Welcome back',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isRegister
                        ? 'Create a local profile to personalize your learning journey.'
                        : 'Sign in with your Prepwise email to continue practicing.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 20),
                  SegmentedButton<AuthMode>(
                    segments: const [
                      ButtonSegment<AuthMode>(
                        value: AuthMode.login,
                        label: Text('Login'),
                        icon: Icon(Icons.login_rounded),
                      ),
                      ButtonSegment<AuthMode>(
                        value: AuthMode.register,
                        label: Text('Register'),
                        icon: Icon(Icons.person_add_alt_1_rounded),
                      ),
                    ],
                    selected: <AuthMode>{_mode},
                    onSelectionChanged: (selection) => _switchMode(selection.first),
                  ),
                  const SizedBox(height: 18),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        key: _formKey,
                        autovalidateMode:
                            _submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_errorMessage != null) ...[
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.accentRose.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.error_outline_rounded, color: AppTheme.accentRose, size: 20),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _errorMessage!,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: AppTheme.accentRose,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                            ],
                            if (isRegister) ...[
                              TextFormField(
                                key: const ValueKey('auth_name_field'),
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'Full Name',
                                  hintText: 'e.g. Priya Sharma',
                                  prefixIcon: Icon(Icons.person_outline_rounded),
                                ),
                                validator: _validateName,
                              ),
                              const SizedBox(height: 14),
                            ],
                            TextFormField(
                              key: const ValueKey('auth_email_field'),
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Email Address',
                                hintText: 'name@example.com',
                                prefixIcon: Icon(Icons.email_outlined),
                              ),
                              validator: _validateEmail,
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              key: const ValueKey('auth_password_field'),
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: isRegister ? TextInputAction.next : TextInputAction.done,
                              onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(
                                labelText: 'Password',
                                hintText: isRegister ? 'Min 8 chars, letters & numbers' : 'Enter your password',
                                prefixIcon: const Icon(Icons.lock_outline_rounded),
                                suffixIcon: IconButton(
                                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: _validatePassword,
                            ),
                            if (isRegister && _passwordController.text.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(99),
                                      child: LinearProgressIndicator(
                                        value: strength,
                                        minHeight: 5,
                                        backgroundColor: colors.surfaceContainerHighest,
                                        valueColor: AlwaysStoppedAnimation<Color>(_strengthColor(strength)),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    _strengthLabel(strength),
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: _strengthColor(strength),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            if (isRegister) ...[
                              const SizedBox(height: 14),
                              TextFormField(
                                key: const ValueKey('auth_confirm_field'),
                                controller: _confirmController,
                                obscureText: _obscureConfirm,
                                textInputAction: TextInputAction.done,
                                decoration: InputDecoration(
                                  labelText: 'Confirm Password',
                                  hintText: 'Re-enter your password',
                                  prefixIcon: const Icon(Icons.verified_user_outlined),
                                  suffixIcon: IconButton(
                                    tooltip: _obscureConfirm ? 'Show password' : 'Hide password',
                                    onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                                    icon: Icon(
                                      _obscureConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                    ),
                                  ),
                                ),
                                validator: _validateConfirmPassword,
                              ),
                            ],
                            const SizedBox(height: 20),
                            FilledButton(
                              key: const ValueKey('auth_submit_button'),
                              onPressed: _isBusy ? null : _submit,
                              child: _isBusy
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                  : Text(isRegister ? 'Create Account' : 'Sign In'),
                            ),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () => _switchMode(isRegister ? AuthMode.login : AuthMode.register),
                              child: Text(
                                isRegister
                                    ? 'Already have an account? Sign In'
                                    : 'New to Prepwise? Create an account',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.offline_pin_rounded, size: 16, color: colors.onSurfaceVariant),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Offline demo account — stored locally on this device only.',
                          style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
