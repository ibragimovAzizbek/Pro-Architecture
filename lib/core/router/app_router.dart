import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import '../../features/user/presentation/screens/user_screen.dart';

// Route nomlari — magic string ishlatilmaydi
class AppRoutes {
  AppRoutes._();

  static const String users = '/users';
  static const String userDetail = '/users/:id';
}

@lazySingleton
class AppRouter {
  GoRouter get router => GoRouter(
    initialLocation: AppRoutes.users,
    debugLogDiagnostics: true, // Debug mode da route loglarini ko'rsatadi
    routes: [
      GoRoute(
        path: AppRoutes.users,
        builder: (context, state) => const UserScreen(),
      ),
      GoRoute(
        path: AppRoutes.userDetail,
        builder: (context, state) {
          // URL dan parametr olish
          final id = int.parse(state.pathParameters['id']!);
          return UserDetailScreen(userId: id);
        },
      ),
    ],
    // Xatolik sahifasi
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Sahifa topilmadi: ${state.error}'),
      ),
    ),
  );
}

// Placeholder — keyinchalik to'ldiriladi
class UserDetailScreen extends StatelessWidget {
  final int userId;
  const UserDetailScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('User #$userId')),
      body: Center(child: Text('User detail — $userId')),
    );
  }
}
