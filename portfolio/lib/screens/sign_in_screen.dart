import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../theme/theme.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    final auth = context.read<AuthProvider>();
    final success = await auth.signIn(
      _emailController.text,
      _passwordController.text,
    );
    if (success && mounted) {
      context.go('/portfolio');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome\nBack', style: text.headlineLarge),
                const SizedBox(height: AppTheme.spacingSm),
                Text('Sign in to your portfolio', style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                const SizedBox(height: AppTheme.spacingXl),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  onChanged: (_) => auth.clearError(),
                ),
                const SizedBox(height: AppTheme.spacingMd),
                TextField(
                  controller: _passwordController,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  onChanged: (_) => auth.clearError(),
                ),
                if (auth.error != null) ...[
                  const SizedBox(height: AppTheme.spacingSm),
                  Text(auth.error!, style: text.bodySmall?.copyWith(color: colors.error)),
                ],
                const SizedBox(height: AppTheme.spacingXl),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: auth.isLoading ? null : _handleSignIn,
                    child: auth.isLoading
                        ? SizedBox(
                      height: AppTheme.iconMd,
                      width: AppTheme.iconMd,
                      child: CircularProgressIndicator(strokeWidth: 2, color: colors.onPrimary),
                    )
                        : const Text('Sign In'),
                  ),
                ),
                const SizedBox(height: AppTheme.spacingMd),
                Center(
                  child: TextButton(
                    onPressed: () => context.go('/sign-up'),
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            style: text.bodyMedium?.copyWith(color: colors.primary, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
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
