import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_account.dart';

/// Offline-first local registration controller persisted via SharedPreferences.
/// Note: Intended for local demo profiles only (not a remote authentication server).
class AuthController extends ChangeNotifier {
  static const _kAccountsKey = 'wt_registered_accounts';
  static const _kCurrentEmailKey = 'wt_current_user_email';
  static const int maxFailedAttempts = 5;
  static const Duration lockoutDuration = Duration(seconds: 30);

  final Map<String, Map<String, dynamic>> _accounts = {};
  UserAccount? _currentUser;
  bool _isLoaded = false;
  int _failedAttempts = 0;
  DateTime? _lockoutUntil;

  UserAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;
  bool get isLoaded => _isLoaded;
  int get registeredCount => _accounts.length;
  int get failedAttempts => _failedAttempts;

  bool get isLockedOut =>
      _lockoutUntil != null && DateTime.now().isBefore(_lockoutUntil!);

  int get lockoutSecondsRemaining {
    if (_lockoutUntil == null) return 0;
    final diff = _lockoutUntil!.difference(DateTime.now()).inSeconds;
    return diff > 0 ? diff + 1 : 0;
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kAccountsKey);
    _accounts.clear();
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          for (final entry in decoded.entries) {
            if (entry.value is Map<String, dynamic>) {
              _accounts[entry.key.toLowerCase()] =
                  Map<String, dynamic>.from(entry.value as Map<String, dynamic>);
            }
          }
        }
      } catch (_) {
        // Ignore corrupted local cache rather than crashing on startup.
      }
    }

    final currentEmail = prefs.getString(_kCurrentEmailKey)?.toLowerCase();
    if (currentEmail != null && _accounts.containsKey(currentEmail)) {
      _currentUser = UserAccount.fromJson(_accounts[currentEmail]);
    } else {
      _currentUser = null;
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final nameError = RegistrationValidators.validateName(name);
    if (nameError != null) {
      return AuthResult(success: false, message: nameError);
    }

    final emailError = RegistrationValidators.validateEmail(email);
    if (emailError != null) {
      return AuthResult(success: false, message: emailError);
    }

    final passwordError = RegistrationValidators.validatePassword(password);
    if (passwordError != null) {
      return AuthResult(success: false, message: passwordError);
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (_accounts.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email is already registered.',
      );
    }

    final account = UserAccount(
      name: name.trim(),
      email: normalizedEmail,
      registeredAt: DateTime.now(),
    );

    final record = account.toJson()
      ..['passwordDigest'] = _saltedDigest(normalizedEmail, password);
    _accounts[normalizedEmail] = record;
    _currentUser = account;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kAccountsKey, jsonEncode(_accounts));
    await prefs.setString(_kCurrentEmailKey, normalizedEmail);

    notifyListeners();
    return AuthResult(
      success: true,
      message: 'Account created! Welcome to WorkTerms, ${account.name}.',
    );
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    if (isLockedOut) {
      return AuthResult(
        success: false,
        message:
            'Too many failed attempts. Please wait ${lockoutSecondsRemaining}s before trying again.',
      );
    }

    final emailError = RegistrationValidators.validateEmail(email);
    if (emailError != null) {
      return AuthResult(success: false, message: emailError);
    }

    final passwordError = RegistrationValidators.validateLoginPassword(password);
    if (passwordError != null) {
      return AuthResult(success: false, message: passwordError);
    }

    final normalizedEmail = email.trim().toLowerCase();
    final record = _accounts[normalizedEmail];
    final storedDigest = record?['passwordDigest'];
    final computedDigest = _saltedDigest(normalizedEmail, password);

    final validCredentials = record != null &&
        storedDigest is String &&
        _constantTimeEquals(storedDigest, computedDigest);

    if (!validCredentials) {
      _failedAttempts += 1;
      if (_failedAttempts >= maxFailedAttempts) {
        _lockoutUntil = DateTime.now().add(lockoutDuration);
        notifyListeners();
        return AuthResult(
          success: false,
          message:
              'Too many failed login attempts. Try again in ${lockoutDuration.inSeconds} seconds.',
        );
      }
      final remaining = maxFailedAttempts - _failedAttempts;
      notifyListeners();
      return AuthResult(
        success: false,
        message:
            'Invalid email or password. ($remaining ${remaining == 1 ? 'attempt' : 'attempts'} remaining)',
      );
    }

    final account = UserAccount.fromJson(record);
    if (account == null) {
      return const AuthResult(
        success: false,
        message: 'Unable to load your profile. Please register again.',
      );
    }

    _failedAttempts = 0;
    _lockoutUntil = null;
    _currentUser = account;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kCurrentEmailKey, normalizedEmail);

    notifyListeners();
    return AuthResult(
      success: true,
      message: 'Signed in successfully. Welcome back, ${account.name}!',
    );
  }

  Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kCurrentEmailKey);
    notifyListeners();
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  // Pure-Dart salted digest so raw passwords are never stored in SharedPreferences.
  String _saltedDigest(String email, String password) {
    final input = utf8.encode('workterms_v1::$email::$password');
    var h1 = 0x811c9dc5;
    var h2 = 0x01000193;
    for (final byte in input) {
      h1 ^= byte;
      h1 = (h1 * 0x01000193) & 0xFFFFFFFF;
      h2 = ((h2 << 5) + h2 + byte) & 0xFFFFFFFF;
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}${h2.toRadixString(16).padLeft(8, '0')}';
  }
}
