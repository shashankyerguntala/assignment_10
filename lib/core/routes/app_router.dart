import 'package:assignment_10/presentation/features/home/screens/home_screen.dart';
import 'package:assignment_10/presentation/features/login/screens/sign_in_screen.dart';
import 'package:assignment_10/presentation/features/login/screens/sign_up_screen.dart';
import 'package:assignment_10/presentation/features/welcome/screens/welcome.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final GoRouter appRoutes = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SignInScreen()),
      GoRoute(path: '/Home', builder: (context, state) => HomeScreen()),
      GoRoute(path: '/SignIn', builder: (context, state) => SignInScreen()),
      GoRoute(path: '/SignUp', builder: (context, state) => SignUpScreen()),
      GoRoute(path: '/Welcome', builder: (context, state) => Welcome()),
    ],
  );
}
