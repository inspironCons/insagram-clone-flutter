import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_state_provider.dart';
import '../../../core/services/token_storage_service.dart';
import '../../../core/theme/app_design_tokens.dart';
import '../providers/function_provider.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsyncValue = ref.watch(profileControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.primaryBackground(context),
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground(context),
        elevation: 0,
        title: Text(
          profileAsyncValue.maybeWhen(
            data: (user) => user.username,
            orElse: () => 'Profile',
          ),
          style: TextStyle(
            color: AppColors.textPrimary(context),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: AppColors.textPrimary(context)),
            onPressed: () {
              _showMenu(context, ref);
            },
          ),
        ],
      ),
      body: profileAsyncValue.when(
        data: (user) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.border(context),
                child: Icon(Icons.person, size: 50, color: AppColors.textSecondary(context)),
              ),
              const SizedBox(height: 16),
              Text(
                user.username, // Menampilkan username dari data API
                style: AppTextStyles.bodyText(context).copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                user.email, // Menampilkan email dari data API
                style: AppTextStyles.bodyText(context).copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error: $error', style: AppTextStyles.bodyText(context)),
        ),
      ),
    );
  }

  void _showMenu(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.primaryBackground(context),
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text('Logout', style: TextStyle(color: Colors.red)),
                onTap: () async {
                  // 1. Clear Tokens
                  final tokenStorage = ref.read(tokenStorageServiceProvider);
                  await tokenStorage.clearTokens();

                  // 2. Refresh Auth State to trigger Redirect
                  if (context.mounted) {
                    Navigator.pop(context); // Tutup bottom sheet
                    ref.invalidate(authStateProvider); // Router akan otomatis redirect ke Login
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}