import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

// Equatable — state larni solishtirish uchun (gereksiz rebuild oldini oladi)
abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

// Ilova endigina ochildi
class UserInitial extends UserState {
  const UserInitial();
}

// Yuklanmoqda
class UserLoading extends UserState {
  const UserLoading();
}

// Ma'lumot tayyor
class UserLoaded extends UserState {
  final List<User> users;
  const UserLoaded(this.users);

  @override
  List<Object?> get props => [users]; // Equatable shu listni solishtiradi
}

// Xatolik
class UserError extends UserState {
  final String message;
  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}
