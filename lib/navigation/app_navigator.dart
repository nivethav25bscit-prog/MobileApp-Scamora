import 'package:material_ui/material_ui.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/welcome_screen.dart';

/// Route names for the unauthenticated AuthStack.
abstract final class AuthRoutes {
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
}

/// Route names for the authenticated AppStack.
abstract final class AppRoutes {
  static const String home = '/home';
}

/// Unauthenticated navigation stack: Welcome, Login, and Register.
class AuthStack extends StatelessWidget {
  const AuthStack({
    super.key,
    required this.onAuthenticated,
  });

  final void Function(String email) onAuthenticated;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: AuthRoutes.welcome,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AuthRoutes.login:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (navContext) => LoginScreen(
                onRegisterPressed: () {
                  Navigator.of(navContext).pushReplacementNamed(
                    AuthRoutes.register,
                  );
                },
                onLoginSuccess: (email, _) => onAuthenticated(email),
              ),
            );
          case AuthRoutes.register:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (navContext) => RegisterScreen(
                onLoginPressed: () {
                  Navigator.of(navContext).pushReplacementNamed(
                    AuthRoutes.login,
                  );
                },
                onRegisterSuccess: (_, email) => onAuthenticated(email),
              ),
            );
          case AuthRoutes.welcome:
          default:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (navContext) => WelcomeScreen(
                onLoginPressed: () {
                  Navigator.of(navContext).pushNamed(AuthRoutes.login);
                },
                onRegisterPressed: () {
                  Navigator.of(navContext).pushNamed(AuthRoutes.register);
                },
              ),
            );
        }
      },
    );
  }
}

/// Authenticated navigation stack.
class AppStack extends StatelessWidget {
  const AppStack({
    super.key,
    required this.userEmail,
    required this.onLogout,
  });

  final String userEmail;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: AppRoutes.home,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.home:
          default:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => HomeScreen(
                userEmail: userEmail,
                onLogout: onLogout,
              ),
            );
        }
      },
    );
  }
}

/// Root navigator switching between AuthStack and AppStack.
class ScamoraNavigator extends StatefulWidget {
  const ScamoraNavigator({super.key});

  @override
  State<ScamoraNavigator> createState() => _ScamoraNavigatorState();
}

class _ScamoraNavigatorState extends State<ScamoraNavigator> {
  String? _authenticatedEmail;

  void _handleAuthenticated(String email) {
    setState(() {
      _authenticatedEmail = email;
    });
  }

  void _handleLogout() {
    setState(() {
      _authenticatedEmail = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticatedEmail != null) {
      return AppStack(
        userEmail: _authenticatedEmail!,
        onLogout: _handleLogout,
      );
    }
    return AuthStack(onAuthenticated: _handleAuthenticated);
  }
}
