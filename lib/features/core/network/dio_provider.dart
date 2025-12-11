import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:instagram_clone/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:instagram_clone/features/core/services/token_storage_service.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(Ref ref) {
  final tokenStorage = ref.read(tokenStorageServiceProvider);
  
  // Base Options (Global)
  final options = BaseOptions(
    baseUrl: dotenv.env['SUPABASE_URL'] ?? '',
    headers: {
      'apikey': dotenv.env['SUPABASE_KEY'] ?? '', // API Key wajib untuk Supabase
      'Content-Type': 'application/json',
    },
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  );

  final dio = Dio(options);

  // Tambahkan Interceptor
  dio.interceptors.add(
    AuthInterceptor(
      dio: dio, 
      tokenStorage: tokenStorage, 
      ref: ref
    )
  );
  
  // Log Interceptor (Optional: untuk debug)
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

  return dio;
}

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final TokenStorageService tokenStorage;
  final Ref ref;

  AuthInterceptor({
    required this.dio,
    required this.tokenStorage,
    required this.ref,
  });

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    // Sisipkan Access Token secara otomatis jika ada
    final token = await tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    
    // Cek apakah error 401 Unauthorized
    if (err.response?.statusCode == 401) {
      print('⚠️ 401 Detected: Trying to Refresh Token...');
      
      final refreshToken = await tokenStorage.getRefreshToken();
      
      // Jika tidak ada refresh token, biarkan error (nanti logout)
      if (refreshToken == null) {
        return super.onError(err, handler);
      }

      try {
        // --- PROSES REFRESH TOKEN ---
        // Kita menggunakan instance Dio BARU agar tidak terkena interceptor ini lagi (infinite loop)
        final refreshDio = Dio(BaseOptions(
          baseUrl: dotenv.env['SUPABASE_URL'] ?? '',
          headers: {
            'apikey': dotenv.env['SUPABASE_KEY'] ?? '',
            'Content-Type': 'application/json',
          },
        ));

        // Hit Endpoint Refresh Token Supabase
        final response = await refreshDio.post(
          '/auth/v1/token?grant_type=refresh_token',
          data: {
            "refresh_token": refreshToken,
          },
        );

        if (response.statusCode == 200) {
          // 1. Simpan Token Baru
          final newAccessToken = response.data['access_token'];
          final newRefreshToken = response.data['refresh_token'];
          
          await tokenStorage.saveAccessToken(newAccessToken);
          await tokenStorage.saveRefreshToken(newRefreshToken);
          print('✅ Token Refreshed Successfully!');

          // 2. Ulangi Request yang Gagal tadi dengan Token Baru
          final originalRequest = err.requestOptions;
          originalRequest.headers['Authorization'] = 'Bearer $newAccessToken';
          
          final clonedRequest = await dio.fetch(originalRequest);
          return handler.resolve(clonedRequest);
        }
      } catch (refreshError) {
        print('❌ Failed to Refresh Token: $refreshError');
        // Jika Refresh Token juga gagal/expired -> Force Logout
        await tokenStorage.clearTokens();
        ref.invalidate(authStateProvider); // Redirect ke Login
      }
    }

    return super.onError(err, handler);
  }
}
