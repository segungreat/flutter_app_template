import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../storage/storage_service.dart';

class AuthInterceptor extends QueuedInterceptor {
  final StorageService _storageService;
  final Dio _dio;

  AuthInterceptor(this._storageService, this._dio);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Get access token from storage
    final accessToken = await _storageService.getString(
      AppConstants.accessTokenKey,
    );

    // Add token to headers if available
    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Check if error is 401 (Unauthorized)
    if (err.response?.statusCode == 401) {
      // Try to refresh token
      final refreshed = await _refreshToken();

      if (refreshed) {
        // Retry the original request
        try {
          final options = err.requestOptions;
          final accessToken = await _storageService.getString(
            AppConstants.accessTokenKey,
          );

          options.headers['Authorization'] = 'Bearer $accessToken';

          final response = await _dio.fetch(options);
          return handler.resolve(response);
        } catch (e) {
          return handler.next(err);
        }
      } else {
        // Clear tokens and redirect to login
        await _clearAuthData();
        return handler.next(err);
      }
    }

    return handler.next(err);
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _storageService.getString(
        AppConstants.refreshTokenKey,
      );

      if (refreshToken == null || refreshToken.isEmpty) {
        return false;
      }

      // Create a new Dio instance to avoid infinite loops
      final refreshDio = Dio();
      final response = await refreshDio.post(
        '${_dio.options.baseUrl}/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['access_token'] as String?;
        final newRefreshToken = response.data['refresh_token'] as String?;

        if (newAccessToken != null) {
          await _storageService.setString(
            AppConstants.accessTokenKey,
            newAccessToken,
          );
        }

        if (newRefreshToken != null) {
          await _storageService.setString(
            AppConstants.refreshTokenKey,
            newRefreshToken,
          );
        }

        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> _clearAuthData() async {
    await _storageService.remove(AppConstants.accessTokenKey);
    await _storageService.remove(AppConstants.refreshTokenKey);
    await _storageService.remove(AppConstants.userKey);
  }
}
