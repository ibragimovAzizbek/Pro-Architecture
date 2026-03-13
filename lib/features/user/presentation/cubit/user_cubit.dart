import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repository/user_repository.dart';
import 'user_state.dart';

// @injectable — har chaqirilganda yangi Cubit yaratiladi
// Factory bo'lishi kerak chunki har screen o'z Cubit iga ega
@injectable
class UserCubit extends Cubit<UserState> {
  final UserRepository _repository; // Abstract class — Impl ni bilmaydi

  UserCubit(this._repository) : super(const UserInitial());

  Future<void> loadUsers() async {
    emit(const UserLoading());

    // Either qaytaradi — fold bilan ikki holat handle qilinadi
    final result = await _repository.getUsers();

    result.fold(
      (failure) => emit(UserError(failure.message)), // Left — xatolik
      (users) => emit(UserLoaded(users)),             // Right — muvaffaqiyat
    );
  }

  Future<void> getUserById(int id) async {
    emit(const UserLoading());

    final result = await _repository.getUserById(id);

    result.fold(
      (failure) => emit(UserError(failure.message)),
      (user) => emit(UserLoaded([user])),
    );
  }
}
