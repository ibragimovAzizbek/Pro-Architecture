import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/app_router.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider — UserCubit ni yaratadi va shu screen ga beradi
    // getIt<UserCubit>() — injectable orqali avtomatik inject qilinadi
    return BlocProvider(
      create: (_) => getIt<UserCubit>()..loadUsers(), // Ochilganda avtomatik yuklaydi
      child: const _UserScreenBody(),
    );
  }
}

class _UserScreenBody extends StatelessWidget {
  const _UserScreenBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Userlar',
          style: TextStyle(fontSize: 18.sp), // ScreenUtil — responsive font
        ),
      ),
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          return switch (state) {
            UserInitial() => const Center(child: Text('Yuklash uchun refresh bosing')),
            UserLoading() => const Center(child: CircularProgressIndicator()),
            UserLoaded()  => _UserList(state: state),
            UserError()   => _ErrorView(state: state),
            _             => const SizedBox.shrink(),
          };
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<UserCubit>().loadUsers(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

// ─── Kichik Widgetlar ─────────────────────────────────────────────────────────

class _UserList extends StatelessWidget {
  final UserLoaded state;
  const _UserList({required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.w), // ScreenUtil — responsive padding
      itemCount: state.users.length,
      separatorBuilder: (_, __) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        final user = state.users[index];
        return Card(
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 8.h,
            ),
            leading: CircleAvatar(
              radius: 20.r, // ScreenUtil — responsive radius
              child: Text(
                user.id.toString(),
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
            title: Text(
              user.name,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              user.email,
              style: TextStyle(fontSize: 13.sp),
            ),
            trailing: Icon(Icons.chevron_right, size: 20.sp),
            // go_router bilan navigatsiya
            onTap: () => context.push(
              AppRoutes.userDetail.replaceAll(':id', user.id.toString()),
            ),
          ),
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  final UserError state;
  const _ErrorView({required this.state});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
            SizedBox(height: 16.h),
            Text(
              state.message,
              style: TextStyle(fontSize: 16.sp),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () => context.read<UserCubit>().loadUsers(),
              child: Text('Qayta urinish', style: TextStyle(fontSize: 14.sp)),
            ),
          ],
        ),
      ),
    );
  }
}
