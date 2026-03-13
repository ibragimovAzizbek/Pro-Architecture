// Barcha xatolik turlari shu yerda
// Either<Failure, Success> da ishlatiladi

abstract class Failure {
  final String message;
  const Failure(this.message);
}

// Internet yo'q
class NetworkFailure extends Failure {
  const NetworkFailure() : super('Internet aloqasi yo\'q');
}

// Server xatosi (500, 503...)
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server xatosi yuz berdi']);
}

// Topilmadi (404)
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Ma\'lumot topilmadi']);
}

// Ruxsat yo'q (401, 403)
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure() : super('Kirish uchun tizimga kiring');
}

// So'rov noto'g'ri (400, 422)
class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Noto\'g\'ri ma\'lumot']);
}

// Noma'lum xatolik
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Noma\'lum xatolik yuz berdi']);
}
