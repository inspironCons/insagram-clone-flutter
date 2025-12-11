import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:instagram_clone/features/core/services/token_storage_service.dart';

part 'auth_state_provider.g.dart';

@riverpod
class AuthState extends _$AuthState {
  @override
  FutureOr<bool> build() async {
    final tokenStorage = ref.watch(tokenStorageServiceProvider);
    return await tokenStorage.hasAccessToken();
  }
  
  // Method untuk memaksa refresh status (misal setelah login/logout)
  // Meskipun riverpod akan otomatis refresh jika dependency berubah, 
  // TokenStorageService kita saat ini tidak reaktif (hanya method biasa).
  // Jadi kita bisa panggil invalidateSelf() dari luar.
}
