import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.g.dart'; // GENERATED — json_serializable tomonidan

// @JsonSerializable — fromJson/toJson ni avtomatik generatsiya qiladi
@JsonSerializable()
class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  // JSON → UserModel (generated)
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  // UserModel → JSON (generated)
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  // API Model → Domain Entity
  // Data qatlami domain qatlamiga o'tkaziladi
  User toEntity() => User(
        id: id,
        name: name,
        email: email,
        phone: phone,
      );
}
