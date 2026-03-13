import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'endpoints.dart';
import 'api_interceptor.dart';

// @lazySingleton — bitta Dio instance, hamma joyda shu ishlatiladi
// @module — bu klass DI uchun provider ekanligini bildiradi
@module
abstract class NetworkModule {

  // Dio ni singleton sifatida yaratadi
  // ApiInterceptor avtomatik inject qilinadi
  @lazySingleton
  Dio dio(ApiInterceptor interceptor) {
    final dio = Dio(
      BaseOptions(
        baseUrl: Endpoints.baseUrl,
        connectTimeout: Endpoints.connectTimeout,
        receiveTimeout: Endpoints.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Interceptor qo'shiladi
    dio.interceptors.add(interceptor);

    return dio;
  }
}
