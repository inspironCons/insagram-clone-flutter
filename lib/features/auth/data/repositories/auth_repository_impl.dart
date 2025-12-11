import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';
import 'package:instagram_clone/features/auth/domain/repositories/auth_repository.dart';
import 'package:instagram_clone/features/core/services/token_storage_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final TokenStorageService _tokenStorage;
  final Dio _dio;

  AuthRepositoryImpl(this._tokenStorage)
      : _dio = Dio(BaseOptions(
          baseUrl: dotenv.env['SUPABASE_URL'] ?? '',
          headers: {
            'apikey': dotenv.env['SUPABASE_KEY'] ?? '',
            'Content-Type': 'application/json',
          },
        ));

  @override
  Future<UserEntity> registerAccount({
    required String email,
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/v1/signup',
        data: {
          "email": email,
          "password": password,
          "data": {
            "username": username,
          },
        },
      );

      final data = response.data;
      
      // Ambil token dari response (Supabase mengembalikan access_token langsung di root json saat signup)
      final accessToken = data['access_token'];
      final refreshToken = data['refresh_token'];
      final user = data['user'];
      
      if (accessToken != null && refreshToken != null) {
        await _tokenStorage.saveAccessToken(accessToken);
        await _tokenStorage.saveRefreshToken(refreshToken);
      }

      return UserEntity(
        id: user['id'],
        email: user['email'],
        username: user['user_metadata']['username'] ?? username,
      );
    } on DioException catch (e) {
      // Handle error dari Supabase (misal: email sudah terdaftar)
      final message = e.response?.data['msg'] ?? e.message ?? 'Terjadi kesalahan jaringan';
      throw Exception(message);
    } catch (e) {
      throw Exception('Terjadi kesalahan tak terduga: $e');
    }
  }

  @override
  Future<UserEntity> login({required String email, required String password}) async {
    try {
      final response = await _dio.post(
        '/auth/v1/token?grant_type=password',
        data: {
          "email": email,
          "password": password,
        },
      );

      final data = response.data;

      final accessToken = data['access_token'];
      final refreshToken = data['refresh_token'];
      final user = data['user'];

      if (accessToken != null && refreshToken != null) {
        await _tokenStorage.saveAccessToken(accessToken);
        await _tokenStorage.saveRefreshToken(refreshToken);
      }

      return UserEntity(
        id: user['id'],
        email: user['email'],
        username: user['user_metadata']['username'] ?? '',
      );
    } on DioException catch (e) {
      final message = e.response?.data['error_description'] ?? 
                      e.response?.data['msg'] ?? 
                      e.message ?? 
                      'Gagal Login';
      throw Exception(message);
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}