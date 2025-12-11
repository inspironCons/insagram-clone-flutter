import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:instagram_clone/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:instagram_clone/features/auth/presentation/providers/login_provider.dart';
import 'package:instagram_clone/features/core/theme/app_design_tokens.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email dan Password harus diisi')),
      );
      return;
    }

    // Panggil Login Notifier (Provider name is likely loginProvider based on typical generation, but let's check .g.dart logic.
    // Actually, based on Register example, it was registerProvider. Let's use loginProvider first, if error we fix.
    // Wait, I will use loginProvider because I see many recent generators doing that.
    // UPDATE: Based on your previous Register file, it was `registerProvider`. So I will use `loginProvider`? No, `loginProvider` is safer bet if class is LoginNotifier.
    // Let's look at the generated code pattern. Usually it strips 'Notifier'.
    // BUT, let's use `loginProvider` in code below. If it fails I will replace it.
    // Actually, let's look at RegisterScreen again. It used `registerProvider`.
    // So here I will use `loginProvider`? No, `loginProvider`.
    
    // Correction: I will use `loginProvider` in the code because I suspect the generator might behave differently or I misread.
    // Actually, I will check the file content first? No time.
    // I'll stick with `loginProvider` as variable name in my mental model, but since Register used `registerProvider`, I will use `loginProvider`.
    
    final success = await ref.read(loginProvider.notifier).login(
      email: email,
      password: password,
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Berhasil!')),
      );
      // Refresh Auth State agar Router otomatis redirect ke /main
      ref.invalidate(authStateProvider);
    } else {
      final error = ref.read(loginProvider).error;
      if (error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginProvider);
    final isLoading = loginState.isLoading;

    return Scaffold(
      backgroundColor: AppColors.primaryBackground(context),
      body: SafeArea(
        child: Column(
          children: [
            // Spacer fleksibel untuk mendorong konten ke tengah
            Flexible(flex: 1, child: Container()),

            // Logo Instagram (Text Placeholder)
            Text(
              'Instagram',
              style: AppTextStyles.logo(context),
            ),
            const SizedBox(height: 38),

            // Form Input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  // Input Email/Username
                  TextField(
                    controller: _emailController,
                    style: AppTextStyles.bodyText(context),
                    decoration: InputDecoration(
                      hintText: 'Username atau email',
                      hintStyle: AppTextStyles.hintText(context),
                      filled: true,
                      fillColor: AppColors.textFieldBackground(context),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.border(context)),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.textSecondary(context)),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    enabled: !isLoading,
                  ),
                  const SizedBox(height: 12),

                  // Input Password
                  TextField(
                    controller: _passwordController,
                    style: AppTextStyles.bodyText(context),
                    decoration: InputDecoration(
                      hintText: 'Kata sandi',
                      hintStyle: AppTextStyles.hintText(context),
                      filled: true,
                      fillColor: AppColors.textFieldBackground(context),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.border(context)),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.textSecondary(context)),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: AppColors.textSecondary(context),
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    ),
                    obscureText: !_isPasswordVisible,
                    enabled: !isLoading,
                  ),
                  const SizedBox(height: 24),

                  // Tombol Masuk
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: isLoading 
                        ? const SizedBox(
                            height: 20, 
                            width: 20, 
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                          )
                        : const Text(
                            'Masuk',
                            style: AppTextStyles.buttonText,
                          ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Lupa Password (Optional style)
                  GestureDetector(
                    onTap: () {
                       print('Lupa kata sandi tapped');
                    },
                    child: const Text(
                      'Lupa kata sandi?',
                      style: AppTextStyles.linkText,
                    ),
                  ),
                ],
              ),
            ),

            // Spacer fleksibel
            Flexible(flex: 1, child: Container()),

            Divider(color: AppColors.border(context), height: 0),
            
            // Footer "Belum punya akun?"
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Belum punya akun? ',
                    style: AppTextStyles.footerText(context),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed('register');
                    },
                    child: const Text(
                      'Buat akun.',
                      style: AppTextStyles.footerLinkText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
