import 'package:casttime/app/di/injection.dart';
import 'package:casttime/core/storage/token_storage.dart';
import 'package:casttime/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage, @Named('noAuth') this._plainDio);

  final TokenStorage _tokenStorage;
  final Dio _plainDio;
  static const withAuthentication = 'withAuthentication';

  Future<bool>? _refreshInFlight;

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
    final options = err.requestOptions;
    final needsAuth = options.extra[withAuthentication] == true;

    // 1. Nicht zuständig
    if (err.response?.statusCode != 401 || !needsAuth) {
      return handler.next(err);
    }

    // 2. Schon einmal versucht → aufgeben
    if (options.extra['retried'] == true) {
      await getIt<AuthCubit>().logout();
      return handler.next(err);
    }

    // 3. Refresh (nur einer gleichzeitig)
    final refreshed = await _refreshOnce();
    final session = refreshed ? await _tokenStorage.readSession() : null;

    if (session == null) {
      await getIt<AuthCubit>().logout();
      return handler.next(err);
    }

    // 4. Wiederholen
    options.extra['retried'] = true;
    options.headers['Authorization'] = 'Bearer ${session.tokens.accessToken}';

    try {
      final response = await _plainDio.fetch(options);
      return handler.resolve(response);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await getIt<AuthCubit>().logout();
      }
      return handler.next(e);
    }
  }

  Future<bool> _refreshOnce() {
    return _refreshInFlight ??= getIt<AuthCubit>()
        .refreshTokenIfNeeded()
        .whenComplete(() => _refreshInFlight = null);
  }
}
