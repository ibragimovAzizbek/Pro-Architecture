import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/endpoints.dart';
import '../../domain/entities/user.dart';
import '../../domain/repository/user_repository.dart';
import '../models/user_model.dart';

// @LazySingleton — bitta instance, UserRepository sifatida ro'yxatdan o'tadi
// as: UserRepository — Cubit abstract class ni ko'radi, Impl ni emas
@LazySingleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final Dio _dio;

  UserRepositoryImpl(this._dio); // Dio avtomatik inject qilinadi

  @override
  Future<Either<Failure, List<User>>> getUsers() async {
    try {
      final response = await _dio.get(Endpoints.users);

      // JSON → UserModel → User (entity)
      final users = (response.data as List)
          .map((json) => UserModel.fromJson(json).toEntity())
          .toList();

      return Right(users); // Muvaffaqiyat
    } catch (e) {
      return Left(ErrorHandler.handle(e)); // Xatolik
    }
  }

  @override
  Future<Either<Failure, User>> getUserById(int id) async {
    try {
      final response = await _dio.get('${Endpoints.users}/$id');
      final user = UserModel.fromJson(response.data).toEntity();
      return Right(user);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
