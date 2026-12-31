class PrepwiseUser {
  const PrepwiseUser({
    required this.name,
    required this.email,
    required this.passwordDigest,
    required this.createdAt,
  });

  final String name;
  final String email;
  final String passwordDigest;
  final DateTime createdAt;

  String get firstName {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Learner';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'PW';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'passwordDigest': passwordDigest,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PrepwiseUser.fromJson(Map<String, dynamic> json) {
    return PrepwiseUser(
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      passwordDigest: json['passwordDigest'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}

class AuthResult {
  const AuthResult._({required this.success, this.errorMessage});

  const AuthResult.ok() : this._(success: true);
  const AuthResult.failure(String message) : this._(success: false, errorMessage: message);

  final bool success;
  final String? errorMessage;
}
