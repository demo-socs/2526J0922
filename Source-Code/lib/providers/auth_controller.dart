import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_account.dart';

/// Offline-first local registration controller persisted via SharedPreferences.
/// Note: Intended for local demo profiles only (not a remote authentication server).
class AuthController extends ChangeNotifier {
  static const _kAccountsKey = 'wt_registered_accounts';
  static const _kCurrentEmailKey = 'wt_current_user_email';

  final Map<String, Map<String, dynamic>> _accounts = {};
  UserAccount? _currentUser;
  bool _isLoaded = false;

  UserAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;
  bool get isLoaded => _isLoaded;
  int get registeredCount => _accounts.length;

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

  Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kCurrentEmailKey);
    notifyListeners();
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
