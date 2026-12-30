import 'dart:convert';
import 'package:material_ui/material_ui.dart';

/// Represents a locally registered Scamora user.
class ScamoraUser {
  const ScamoraUser({
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
      };

  factory ScamoraUser.fromJson(Map<String, dynamic> json) {
    return ScamoraUser(
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }
}

/// Result returned by local authentication operations.
class AuthResult {
  const AuthResult._({
    required this.success,
    this.user,
    this.errorMessage,
  });

  const AuthResult.ok(ScamoraUser user)
      : this._(success: true, user: user);

  const AuthResult.error(String message)
      : this._(success: false, errorMessage: message);

  final bool success;
  final ScamoraUser? user;
  final String? errorMessage;
}

/// Key-value storage abstraction for local authentication.
abstract class AuthStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

/// Default in-memory storage for local prototype and testing.
class InMemoryAuthStorage implements AuthStorage {
  final Map<String, String> _store = {};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _store.remove(key);
  }
}

/// Local authentication controller managing users and current session.
class AuthContext extends ChangeNotifier {
  AuthContext({AuthStorage? storage})
      : _storage = storage ?? InMemoryAuthStorage();

  static const String _usersKey = 'scamora_users';
  static const String _sessionKey = 'scamora_session';

  final AuthStorage _storage;
  ScamoraUser? _currentUser;
  bool _isLoading = true;

  ScamoraUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;

  /// Restores any previously saved local session.
  Future<void> loadSession() async {
    _isLoading = true;
    notifyListeners();

    try {
      final raw = await _storage.read(_sessionKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        _currentUser = ScamoraUser.fromJson(decoded);
      }
    } catch (_) {
      await _storage.delete(_sessionKey);
      _currentUser = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> _readUsersMap() async {
    final raw = await _storage.read(_usersKey);
    if (raw == null || raw.isEmpty) return <String, dynamic>{};
    try {
      return Map<String, dynamic>.from(jsonDecode(raw) as Map);
    } catch (_) {
      return <String, dynamic>{};
    }
  }

  /// Registers a new local account, rejecting duplicate emails or invalid inputs.
  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedName = name.trim();

    if (trimmedName.isEmpty || normalizedEmail.isEmpty || password.isEmpty) {
      return const AuthResult.error(
        'Please complete all required registration fields.',
      );
    }

    try {
      final users = await _readUsersMap();
      if (users.containsKey(normalizedEmail)) {
        return const AuthResult.error(
          'An account with this email already exists.',
        );
      }

      users[normalizedEmail] = {
        'name': trimmedName,
        'email': normalizedEmail,
        'password': password,
      };
      await _storage.write(_usersKey, jsonEncode(users));

      final user = ScamoraUser(name: trimmedName, email: normalizedEmail);
      _currentUser = user;
      await _storage.write(_sessionKey, jsonEncode(user.toJson()));
      notifyListeners();
      return AuthResult.ok(user);
    } catch (_) {
      return const AuthResult.error(
        'Registration failed. Please try again.',
      );
    }
  }

  /// Signs in an existing local user, validating email and password.
  Future<AuthResult> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail.isEmpty || password.isEmpty) {
      return const AuthResult.error('Email and password are required.');
    }

    try {
      final users = await _readUsersMap();
      final record = users[normalizedEmail];
      if (record is! Map) {
        return const AuthResult.error(
          'No account found for this email address.',
        );
      }

      if (record['password'] != password) {
        return const AuthResult.error('Incorrect password. Please try again.');
      }

      final user = ScamoraUser(
        name: record['name'] as String? ?? 'Scamora User',
        email: normalizedEmail,
      );
      _currentUser = user;
      if (rememberMe) {
        await _storage.write(_sessionKey, jsonEncode(user.toJson()));
      } else {
        await _storage.delete(_sessionKey);
      }
      notifyListeners();
      return AuthResult.ok(user);
    } catch (_) {
      return const AuthResult.error('Login failed. Please try again.');
    }
  }

  /// Clears the active local session.
  Future<void> logout() async {
    _currentUser = null;
    await _storage.delete(_sessionKey);
    notifyListeners();
  }
}
