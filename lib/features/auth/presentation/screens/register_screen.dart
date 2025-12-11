import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:instagram_clone/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:instagram_clone/features/auth/presentation/providers/register_provider.dart';
import 'package:instagram_clone/features/core/theme/app_design_tokens.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final email = _emailController.text.trim();
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field harus diisi')),
      );
      return;
    }

    // Panggil Register Notifier
    final success = await ref.read(registerProvider.notifier).register(
          email: email,
          username: username,
          password: password,
        );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registrasi Berhasil! Selamat Datang.')),
      );
      // Refresh Auth State agar Router otomatis redirect ke /main
      ref.invalidate(authStateProvider); 
    } else {
      // Error handling sudah otomatis di-catch oleh AsyncValue, 
      // tapi kita bisa menampilkan pesan error spesifik jika perlu.
      final error = ref.read(registerProvider).error;
      if (error != null && mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Memantau state registrasi (loading/error/data)
    final registerState = ref.watch(registerProvider);
    final isLoading = registerState.isLoading;

    return Scaffold(
      backgroundColor: AppColors.primaryBackground(context),
      body: SafeArea(
        child: Column(
          children: [
            // Spacer
            Flexible(flex: 1, child: Container()),

            // Logo
            Text(
              'Instagram',
              style: AppTextStyles.logo(context),
            ),
            const SizedBox(height: 38),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  // Input Email
                  TextField(
                    controller: _emailController,
                    style: AppTextStyles.bodyText(context),
                    decoration: InputDecoration(
                      hintText: 'Email',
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
                    enabled: !isLoading, // Disable saat loading
                  ),
                  const SizedBox(height: 12),

                  // Input Username
                  TextField(
                    controller: _usernameController,
                    style: AppTextStyles.bodyText(context),
                    decoration: InputDecoration(
                      hintText: 'Username',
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

                  // Tombol Daftar
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _handleRegister,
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
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'Daftar',
                              style: AppTextStyles.buttonText,
                            ),
                    ),
                  ),
                ],
              ),
            ),

            // Spacer
            Flexible(flex: 1, child: Container()),

            Divider(color: AppColors.border(context), height: 0),

            // Footer
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sudah punya akun? ',
                    style: AppTextStyles.footerText(context),
                  ),
                  GestureDetector(
                    onTap: isLoading
                        ? null
                        : () {
                            context.pop(); // Kembali ke halaman Login
                          },
                    child: const Text(
                      'Masuk.',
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
