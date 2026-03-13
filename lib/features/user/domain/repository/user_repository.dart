import 'package:either_dart/either.dart';
import '../../../../core/error/failure.dart';
import '../entities/user.dart';

// Shartnoma — faqat "nima" qilishini bildiradi
// Cubit faqat shu interface ni biladi, Impl ni bilmaydi

abstract class UserRepository {
  // Either — muvaffaqiyat yoki xatolik
  // Left  = Failure (xatolik)
  // Right = List<User> (muvaffaqiyat)
  Future<Either<Failure, List<User>>> getUsers();

  Future<Either<Failure, User>> getUserById(int id);
}
