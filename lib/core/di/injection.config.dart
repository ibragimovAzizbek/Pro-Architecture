// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_template/core/network/api_interceptor.dart' as _i471;
import 'package:flutter_template/core/network/dio_client.dart' as _i964;
import 'package:flutter_template/core/router/app_router.dart' as _i827;
import 'package:flutter_template/core/storage/local_storage.dart' as _i427;
import 'package:flutter_template/features/user/data/repository/user_repository_impl.dart'
    as _i728;
import 'package:flutter_template/features/user/domain/repository/user_repository.dart'
    as _i875;
import 'package:flutter_template/features/user/presentation/cubit/user_cubit.dart'
    as _i694;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final storageModule = _$StorageModule();
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i827.AppRouter>(() => _i827.AppRouter());
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => storageModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i427.LocalStorage>(
        () => _i427.LocalStorage(gh<_i460.SharedPreferences>()));
    gh.factory<_i471.ApiInterceptor>(
        () => _i471.ApiInterceptor(gh<_i427.LocalStorage>()));
    gh.lazySingleton<_i361.Dio>(
        () => networkModule.dio(gh<_i471.ApiInterceptor>()));
    gh.lazySingleton<_i875.UserRepository>(
        () => _i728.UserRepositoryImpl(gh<_i361.Dio>()));
    gh.factory<_i694.UserCubit>(
        () => _i694.UserCubit(gh<_i875.UserRepository>()));
    return this;
  }
}

class _$StorageModule extends _i427.StorageModule {}

class _$NetworkModule extends _i964.NetworkModule {}
