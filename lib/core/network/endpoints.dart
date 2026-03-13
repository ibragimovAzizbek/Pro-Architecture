class Endpoints {
  Endpoints._(); // instantiate qilib bo'lmaydi

  // Base URL — .env yoki flavor dan olinishi mumkin
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Timeout lar
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Endpointlar — har feature o'z endpointlarini shu yerda qo'shadi
  static const String users = '/users';
  static const String posts = '/posts';
}
