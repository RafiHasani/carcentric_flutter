import 'dart:io';

import 'package:carcentric/core/app_providers/app_language_provider.dart';
import 'package:carcentric/core/app_providers/network_stats_provider.dart';
import 'package:carcentric/core/configs/appconfig.dart';
import 'package:carcentric/features/auth/presentation/providers/auth_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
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
    if (token != null) {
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
      return;
    }
    final status = err.response?.statusCode;
    if (status == 500) {
      debugPrint('Global 500 handler triggered');
    }
    return super.onError(err, handler);
  }
}
