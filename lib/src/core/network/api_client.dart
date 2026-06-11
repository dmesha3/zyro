import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/constants/app_strings.dart';
import 'package:zyro/src/core/data/body_res.dart';
import 'package:zyro/src/core/errors/app_exception.dart';
import 'package:zyro/src/core/network/api_endpoints.dart';
import 'package:zyro/src/core/storage/secure_storage_service.dart';

final dioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(secureStorageProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: AppStrings.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      validateStatus: (status) => status != null && status >= 200 && status < 300,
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

  Future<BodyRes> get(
    String path, {
    Map<String, dynamic>? query,
  }) async {
    final response = await _guard(() => _dio.get(path, queryParameters: query));
    return _toBodyRes(response);
  }

  Future<BodyRes> post(String path, {Object? data}) async {
    final response = await _guard(() => _dio.post(path, data: data));
    return _toBodyRes(response);
  }

  Future<Response<dynamic>> _guard(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      String? message;
      if (error.response?.data is Map<String, dynamic>) {
        final body = BodyRes.fromMap(error.response!.data as Map<String, dynamic>);
        message = body.error?.message;
      }
      throw AppException(
        message ?? error.message ?? 'Something went wrong.',
        code: error.response?.statusCode?.toString(),
      );
    }
  }

  BodyRes _toBodyRes(Response<dynamic> response) {
    if (response.data is Map<String, dynamic>) {
      return BodyRes.fromMap(response.data as Map<String, dynamic>);
    }
    return BodyRes(code: 200, data: {'data': response.data});
  }
}
