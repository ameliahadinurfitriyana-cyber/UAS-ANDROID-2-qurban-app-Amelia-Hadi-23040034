import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/jamaah_screen.dart';
import '../screens/admin/rt_screen.dart';
import '../screens/common/announcement_screen.dart';
import '../screens/common/profile_screen.dart';
import '../screens/login_screen.dart';
import '../screens/user/deposit_screen.dart';
import '../screens/user/history_screen.dart';
import '../screens/user/members_screen.dart';
import '../screens/user/user_dashboard_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: auth,
    redirect: (context, state) {
      final loggedIn = auth.isLoggedIn;
      final location = state.uri.toString();
      final loggingIn = location == '/login';

      if (!loggedIn) {
        return loggingIn ? null : '/login';
      }

      if (loggingIn) {
        return auth.role == 'admin' ? '/admin' : '/user';
      }

      if (auth.role == 'admin' && location.startsWith('/user')) {
        return '/admin';
      }

      if (auth.role != 'admin' && location.startsWith('/admin')) {
        return '/user';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(path: '/admin/rt', builder: (context, state) => const RTScreen()),
      GoRoute(
        path: '/admin/jamaah',
        builder: (context, state) => const JamaahScreen(),
      ),
      GoRoute(
        path: '/user',
        builder: (context, state) => const UserDashboardScreen(),
      ),
      GoRoute(
        path: '/user/deposit',
        builder: (context, state) => const DepositScreen(),
      ),
      GoRoute(
        path: '/user/history',
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: '/user/members',
        builder: (context, state) => const MembersScreen(),
      ),
      GoRoute(
        path: '/announcements',
        builder: (context, state) => const AnnouncementScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
