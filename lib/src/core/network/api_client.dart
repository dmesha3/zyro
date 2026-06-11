import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/constants/app_strings.dart';
import 'package:zyro/src/core/errors/app_exception.dart';
import 'package:zyro/src/core/network/api_endpoints.dart';
import 'package:zyro/src/core/storage/secure_storage_service.dart';

extension JsonParser on Map<String, dynamic> {
  T field<T>(String key) {
    final value = this[key];
    if (value is T) return value;
    throw const AppException('Something went wrong. Please try again.');
  }

  T? fieldOrNull<T>(String key) => this[key] as T?;
}

final dioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(secureStorageProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: AppStrings.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await storage.readAccessToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          // Placeholder for refresh flow. The stored refresh token is available
          // through SecureStorageService and can be exchanged at refreshToken.
          await storage.readRefreshToken();
          ApiEndpoints.refreshToken;
        }
        handler.next(error);
      },
    ),
  );

  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioProvider));
});

class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? query,
  }) async {
    final response = await _guard(() => _dio.get(path, queryParameters: query));
    return _mapResponse(response);
  }

  Future<Map<String, dynamic>> post(String path, {Object? data}) async {
    final response = await _guard(() => _dio.post(path, data: data));
    return _mapResponse(response);
  }

  Future<Response<dynamic>> _guard(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      final message = error.response?.data is Map<String, dynamic>
          ? error.response?.data['message']?.toString()
          : null;
      throw AppException(
        message ?? error.message ?? 'Something went wrong.',
        code: error.response?.statusCode?.toString(),
      );
    }
  }

  Map<String, dynamic> _mapResponse(Response<dynamic> response) {
    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    }
    return {'data': response.data};
  }
}
