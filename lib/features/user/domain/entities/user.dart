// Domain Entity — sof Dart class
// Hech qanday annotation, hech qanday package import yo'q
// Bu bizning "haqiqiy" User — API model emas

class User {
  final int id;
  final String name;
  final String email;
  final String phone;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });
}
