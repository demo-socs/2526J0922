enum PasswordStrength {
  weak('Weak', 0.33),
  fair('Fair', 0.66),
  strong('Strong', 1.0);

  const PasswordStrength(this.label, this.score);
  final String label;
  final double score;
}

class UserAccount {
  const UserAccount({
    required this.name,
    required this.email,
    required this.registeredAt,
  });

  final String name;
  final String email;
  final DateTime registeredAt;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'registeredAt': registeredAt.toIso8601String(),
      };

  static UserAccount? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final name = json['name'];
    final email = json['email'];
    final dateStr = json['registeredAt'];
    if (name is! String || email is! String || name.isEmpty || email.isEmpty) {
      return null;
    }
    return UserAccount(
      name: name,
      email: email,
      registeredAt: dateStr is String
          ? (DateTime.tryParse(dateStr) ?? DateTime.now())
          : DateTime.now(),
    );
  }
}

class AuthResult {
  const AuthResult({required this.success, required this.message});

  final bool success;
  final String message;
}

abstract final class RegistrationValidators {
  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final RegExp _hasLetter = RegExp(r'[A-Za-z]');
  static final RegExp _hasDigit = RegExp(r'\d');
  static final RegExp _hasSpecial = RegExp(r'[^A-Za-z0-9]');

  static String? validateName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Please enter your full name.';
    }
    if (trimmed.length < 2) {
      return 'Name must be at least 2 characters.';
    }
    if (trimmed.length > 60) {
      return 'Name must be 60 characters or fewer.';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Please enter your email address.';
    }
    if (!_emailPattern.hasMatch(trimmed)) {
      return 'Please enter a valid email address (e.g. name@example.com).';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Please create a password.';
    }
    if (text.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (!_hasLetter.hasMatch(text) || !_hasDigit.hasMatch(text)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    if ((value ?? '').isEmpty) {
      return 'Please enter your password.';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) {
      return 'Please confirm your password.';
    }
    if (value != password) {
      return 'Passwords do not match.';
    }
    return null;
  }

  static PasswordStrength passwordStrength(String value) {
    if (value.isEmpty) return PasswordStrength.weak;
    var points = 0;
    if (value.length >= 8) points += 1;
    if (value.length >= 12) points += 1;
    if (_hasLetter.hasMatch(value) && _hasDigit.hasMatch(value)) points += 1;
    if (_hasSpecial.hasMatch(value)) points += 1;

    if (points >= 4) return PasswordStrength.strong;
    if (points >= 2) return PasswordStrength.fair;
    return PasswordStrength.weak;
  }
}
