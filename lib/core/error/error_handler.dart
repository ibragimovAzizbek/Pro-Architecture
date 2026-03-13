import 'package:dio/dio.dart';
import 'failure.dart';

// DioException keladi → tegishli Failure qaytaradi
// Repository da try/catch ichida ishlatiladi
class ErrorHandler {
  ErrorHandler._();

  static Failure handle(dynamic error) {
    if (error is DioException) {
      return _handleDioException(error);
    }
    return const UnknownFailure();
  }

  static Failure _handleDioException(DioException error) {
    switch (error.type) {
      // Internet yo'q yoki server topilmadi
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
        return const NetworkFailure();

      // Javob kelmadi
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const ServerFailure('Server javob bermayapti');

      // HTTP status code xatosi
      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response?.statusCode);

      default:
        return const UnknownFailure();
    }
  }

  static Failure _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return const ValidationFailure();
      case 401:
      case 403:
        return const UnauthorizedFailure();
      case 404:
        return const NotFoundFailure();
      case 422:
        return const ValidationFailure('Ma\'lumotlarni tekshiring');
      case 500:
      case 503:
        return const ServerFailure();
      default:
        return const UnknownFailure();
    }
  }
}
