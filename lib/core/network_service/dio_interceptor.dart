import 'dart:io';

import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/presentation/blocs/cubits/network_cubit.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';

class CacheInterceptor extends InterceptorsWrapper {
  final NetworkStatusCubit networkCubit;
  final VoidCallback onUnauthorized;
  final String Function() getLanguageCode;

  CacheInterceptor({
    required this.networkCubit,
    required this.onUnauthorized,
    required this.getLanguageCode,
  });

  @override
  Future onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final local = getLanguageCode();
    final token = Appconfig().token;
    final user = Appconfig().user;

    if (token != null && options.extra['skipAuth'] != true) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = 'application/json';
    options.headers['Accept-Language'] = local;

    return super.onRequest(options, handler);
  }

  @override
  Future onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    networkCubit.setStatus(true);
    debugPrint(response.toString());
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.error is SocketException) {
      networkCubit.setStatus(false);
    }
    if (err.response?.statusCode == 401) {
      onUnauthorized();
      _handleError(err);
      return;
    }
    final status = err.response?.statusCode;
    if (status == 500) {
      debugPrint('Global 500 handler triggered');
    }
    _handleError(err);
    return super.onError(err, handler);
  }

  void _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw Exception('Connection timeout');

      case DioExceptionType.badResponse:
        {
          debugPrint(error.response?.data['message'].toString());
          if (error.response?.data['message'] is List<dynamic>) {
            final errList = error.response?.data['message'] as List<dynamic>;
            throw ErrorModel(
              error: errList.first ?? '',
              statusCode: error.response?.data['statusCode'] ?? 400,
            );
          } else {
            final errList = error.response?.data['message'].toString();
            throw ErrorModel(
              error: errList ?? '',
              statusCode: error.response?.data['statusCode'] ?? 400,
            );
          }
        }

      case DioExceptionType.cancel:
        throw Exception('Request cancelled');

      default:
        throw Exception('Unexpected error occurred');
    }
  }
}
