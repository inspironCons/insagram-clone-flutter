import 'package:dio/dio.dart';
import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';
import 'package:instagram_clone/features/feed/domain/entities/post_entity.dart';
import 'package:instagram_clone/features/function/domain/repositories/function_repository.dart';
import 'package:path/path.dart' as path;

import '../../../feed/domain/entities/author_profile_entity.dart';

class FunctionRepositoryImpl implements FunctionRepository {
  final Dio _dio;

  FunctionRepositoryImpl(this._dio);

  @override
  Future<UserEntity> getByCode() async {
    try {
      // Token otomatis ditambahkan oleh AuthInterceptor di DioProvider
      final response = await _dio.post(
        '/functions/v1/getByCode',
      );

      final body = response.data;

      // Validasi Status Response
      if (body['status'] != 200) {
         throw Exception(body['statusDesc'] ?? 'Gagal mengambil data');
      }

      final data = body['data'];

      return UserEntity(
        id: data['id'],
        email: data['email'],
        username: data['username'],
      );

    } on DioException catch (e) {
      throw Exception(e.message ?? 'Terjadi kesalahan jaringan');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<List<PostEntity>> getListFeed({
    required int pageSize,
    required int page,
  }) async {
    try {
      final response = await _dio.post(
        '/functions/v1/getPostList',
        queryParameters: {
          'pageSize': pageSize,
          'page': page,
        },
      );

      final body = response.data;

      if (body['status'] != 200) {
        throw Exception(body['statusDesc'] ?? 'Gagal mengambil feed');
      }

      final List<dynamic> data = body['data'] ?? [];

      return data.map((json) => PostEntity.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception(e.message ?? 'Terjadi kesalahan jaringan');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<PostEntity> createPost({
    required String caption,
    required String location,
    required String media,
  })async{
    try{
      final formData = FormData.fromMap({
        'caption': caption,
        'location': location,
        'file': await MultipartFile.fromFile(
          media,
          filename: path.basename(media),
        ),
      });
      final response = await _dio.post(
        '/functions/v1/uploadPost',
        data:formData
      );

      final body = response.data;

      if (body['status'] != 200) {
        throw Exception(body['statusDesc'] ?? 'Gagal mengambil feed');
      }
      final data = body["data"];
      return PostEntity(
          id: data["id"],
          caption: data["caption"],
          mediaUrl: data["media_url"],
          mediaType: "",
          createdAt: DateTime.parse(data["created_at"]),
          likesCount: 0,
          authorProfile: AuthorProfileEntity( id: '', username: '',),
          isLiked: false
      );
    }on DioException catch (e) {
      throw Exception(e.message ?? 'Terjadi kesalahan jaringan');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<bool> toggleLike({required String postId}) async {
    try {
      final response = await _dio.post(
        '/functions/v1/toggleLike',
        data: {'post_id': postId},
      );

      final body = response.data;

      if (body['status'] != 200) {
        throw Exception(body['statusDesc'] ?? 'Gagal mengubah status like');
      }

      return true; // Assuming the API returns success if toggle was successful
    } on DioException catch (e) {
      throw Exception(e.message ?? 'Terjadi kesalahan jaringan');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
