import 'package:go_router/go_router.dart';
import 'package:social_media/pages/home_page.dart';
import 'package:social_media/pages/login_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => LoginPage()),
      GoRoute(path: '/home', builder: (context, state) => HomePage()),
    ],
  );
}
