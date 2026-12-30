import 'package:material_ui/material_ui.dart';
import '../context/auth_context.dart';
import '../screens/home_screen.dart';
import '../screens/loading_screen.dart';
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
    required this.authContext,
  });

  final AuthContext authContext;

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
                authContext: authContext,
                onRegisterPressed: () {
                  Navigator.of(navContext).pushReplacementNamed(
                    AuthRoutes.register,
                  );
                },
              ),
            );
          case AuthRoutes.register:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (navContext) => RegisterScreen(
                authContext: authContext,
                onLoginPressed: () {
                  Navigator.of(navContext).pushReplacementNamed(
                    AuthRoutes.login,
                  );
                },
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
    required this.authContext,
  });

  final AuthContext authContext;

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
                user: authContext.currentUser!,
                onLogout: () => authContext.logout(),
              ),
            );
        }
      },
    );
  }
}

/// Root navigator switching between AuthStack and AppStack using AuthContext.
class ScamoraNavigator extends StatefulWidget {
  const ScamoraNavigator({
    super.key,
    this.authContext,
  });

  final AuthContext? authContext;

  @override
  State<ScamoraNavigator> createState() => _ScamoraNavigatorState();
}

class _ScamoraNavigatorState extends State<ScamoraNavigator> {
  late final AuthContext _authContext;
  late final bool _ownsAuthContext;

  @override
  void initState() {
    super.initState();
    _ownsAuthContext = widget.authContext == null;
    _authContext = widget.authContext ?? AuthContext();
    _authContext.loadSession();
  }

  @override
  void dispose() {
    if (_ownsAuthContext) {
      _authContext.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _authContext,
      builder: (context, _) {
        if (_authContext.isLoading) {
          return const LoadingScreen();
        }
        if (_authContext.isAuthenticated) {
          return AppStack(authContext: _authContext);
        }
        return AuthStack(authContext: _authContext);
      },
    );
  }
}
