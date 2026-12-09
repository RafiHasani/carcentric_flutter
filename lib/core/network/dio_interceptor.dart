import 'dart:io';

import 'package:carcentric/core/app_providers/app_language_provider.dart';
import 'package:carcentric/core/app_providers/network_stats_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/core/utils/error_model.dart';
import 'package:carcentric/presentation/providers/auth_provider.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CacheInterceptor extends InterceptorsWrapper {
  final Ref ref;
  final NetworkStatusProvider networkNotifier;

  CacheInterceptor({required this.ref, required this.networkNotifier});
  @override
  Future onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final local = ref.watch(appLangProvider);
    final token = Appconfig().token;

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
    networkNotifier.setState(true);
    debugPrint(response.toString());

    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.error is SocketException) {
      networkNotifier.setState(false);
    }
    if (err.response?.statusCode == 401) {
      ref.read(authProvider.notifier).logoutStateUpdate();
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
