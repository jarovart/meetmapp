import 'package:casttime/app/di/injection.dart';
import 'package:casttime/core/storage/token_storage.dart';
import 'package:casttime/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage, @Named('retry') this._retryDio);

  final TokenStorage _tokenStorage;
  final Dio _retryDio;
  static const withAuthentication = 'withAuthentication';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final withAuth = options.extra[withAuthentication] == true;

    if (withAuth) {
      final session = await _tokenStorage.readSession();
      if (session != null) {
        options.headers['Authorization'] =
            'Bearer ${session.tokens.accessToken}';
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final needsAuth = err.requestOptions.extra[withAuthentication] == true;

    if (err.response?.statusCode != 401 || !needsAuth) {
      return handler.next(err);
    }

    if (err.requestOptions.extra['retried'] == true) {
      await getIt<AuthCubit>().logout();
      return handler.next(err);
    }

    final refreshed = await getIt<AuthCubit>().refreshTokenIfNeeded();
    final session = refreshed ? await _tokenStorage.readSession() : null;

    if (session == null) {
      await getIt<AuthCubit>().logout();
      return handler.next(err);
    }

    err.requestOptions.extra['retried'] = true;
    err.requestOptions.headers['Authorization'] =
        'Bearer ${session.tokens.accessToken}';

    try {
      final response = await _retryDio.fetch(err.requestOptions);
      debugPrint('Token refreshed, retrying request');
      return handler.resolve(response);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await getIt<AuthCubit>().logout();
      }
      return handler.next(e);
    }
  }
}
