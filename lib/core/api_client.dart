import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_config.dart';
import 'api_exception.dart';
import 'token_store.dart';

/// Thin wrapper around Dio with token injection and Arabic error mapping.
class ApiClient {
  ApiClient({required this.tokenStore, String? baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl ?? ApiConfig.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
          headers: const <String, String>{
            'Accept': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
          },
        ),
      ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await tokenStore.read();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          final path = error.requestOptions.path;
          final isAuthRequest =
              path.contains('/auth/login') || path.contains('/auth/activate');

          if (error.response?.statusCode == 401 && !isAuthRequest) {
            _onUnauthorized?.call();
          }

          handler.reject(
            DioException(
              requestOptions: error.requestOptions,
              response: error.response,
              type: error.type,
              error: _mapError(error),
              stackTrace: error.stackTrace,
            ),
          );
        },
      ),
    );
  }

  final Dio _dio;
  final TokenStore tokenStore;

  void Function()? _onUnauthorized;

  void setUnauthorizedHandler(void Function() handler) {
    _onUnauthorized = handler;
  }

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, dynamic>? query,
  }) async {
    return _asMap(
      await _run(() => _dio.get<dynamic>(path, queryParameters: query)),
    );
  }

  Future<Map<String, dynamic>> postJson(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    return _asMap(await _run(() => _dio.post<dynamic>(path, data: body)));
  }

  Future<Map<String, dynamic>> putJson(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    return _asMap(await _run(() => _dio.put<dynamic>(path, data: body)));
  }

  Future<Map<String, dynamic>> deleteJson(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    return _asMap(await _run(() => _dio.delete<dynamic>(path, data: body)));
  }

  Future<Uint8List> getBytes(String path) async {
    try {
      final response = await _dio.get<List<int>>(
        path,
        options: Options(responseType: ResponseType.bytes),
      );
      return Uint8List.fromList(response.data ?? const <int>[]);
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  Future<Response<dynamic>> _run(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  Map<String, dynamic> _asMap(Response<dynamic> response) {
    final data = response.data;
    if (data is Map) {
      return data.cast<String, dynamic>();
    }
    return <String, dynamic>{};
  }

  ApiException _mapError(DioException error) {
    if (error.error is ApiException) {
      return error.error! as ApiException;
    }

    final response = error.response;
    if (response != null) {
      final data = response.data;
      if (data is Map) {
        final map = data.cast<String, dynamic>();
        final fieldErrors = <String, List<String>>{};
        final errors = map['errors'];
        if (errors is Map) {
          errors.forEach((key, value) {
            if (value is List) {
              fieldErrors['$key'] = value.map((item) => '$item').toList();
            } else if (value != null) {
              fieldErrors['$key'] = <String>['$value'];
            }
          });
        }

        return ApiException(
          (map['message'] as String?) ?? 'تعذّر إكمال الطلب.',
          statusCode: response.statusCode,
          errorCode: map['error_code'] as String?,
          fieldErrors: fieldErrors,
        );
      }

      return ApiException(
        'تعذّر إكمال الطلب (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }

    if (error.type == DioExceptionType.connectionError) {
      debugPrint('API unreachable at ${ApiConfig.baseUrl}: ${error.message}');
    }

    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const ApiException(
        'انتهت مهلة الاتصال بالخادم. حاول مرة أخرى.',
      ),
      DioExceptionType.connectionError => const ApiException(
        'تعذّر الاتصال بالخادم. تحقق من الشبكة.',
      ),
      _ => const ApiException('حدث خطأ غير متوقع. حاول مرة أخرى.'),
    };
  }
}
