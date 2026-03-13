import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../storage/local_storage.dart';

// @injectable — get_it ga ro'yxatdan o'tkazadi
@injectable
class ApiInterceptor extends Interceptor {
  final LocalStorage _localStorage;

  ApiInterceptor(this._localStorage);

  // Har bir so'rov yuborilishidan OLDIN ishlaydi
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Token mavjud bo'lsa, headerga qo'shadi
    final token = _localStorage.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // Logging
    print('┌── REQUEST ──────────────────────────');
    print('│ ${options.method} ${options.uri}');
    print('│ Headers: ${options.headers}');
    print('└─────────────────────────────────────');

    handler.next(options); // So'rovni davom ettiradi
  }

  // Javob kelganda ishlaydi
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('┌── RESPONSE ─────────────────────────');
    print('│ Status: ${response.statusCode}');
    print('│ Data: ${response.data}');
    print('└─────────────────────────────────────');

    handler.next(response);
  }

  // Xatolik bo'lganda ishlaydi
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('┌── ERROR ────────────────────────────');
    print('│ ${err.type}: ${err.message}');
    print('└─────────────────────────────────────');

    // 401 — token muddati tugagan, logout qilish kerak
    if (err.response?.statusCode == 401) {
      _localStorage.clearToken();
      // Router ga logout signali berish mumkin
    }

    handler.next(err);
  }
}
