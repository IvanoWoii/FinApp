// lib/core/error/failures.dart

abstract class Failure {
  final String message;
  final String code;

  const Failure({required this.message, required this.code});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Failure && other.message == message && other.code == code;
  }

  @override
  int get hashCode => message.hashCode ^ code.hashCode;

  @override
  String toString() => 'Failure(message: $message, code: $code)';
}

// Server Failures
class ServerFailure extends Failure {
  const ServerFailure({required super.message, required super.code});
}

// Cache Failures
class CacheFailure extends Failure {
  const CacheFailure({required super.message, required super.code});
}

// Network Failures
class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, required super.code});
}

// Authentication Failures
class AuthFailure extends Failure {
  const AuthFailure({required super.message, required super.code});

  // Predefined auth failures
  static const AuthFailure invalidCredentials = AuthFailure(
    message: 'Email atau password salah',
    code: 'invalid-credentials',
  );

  static const AuthFailure userNotFound = AuthFailure(
    message: 'User tidak ditemukan',
    code: 'user-not-found',
  );

  static const AuthFailure emailAlreadyExists = AuthFailure(
    message: 'Email sudah terdaftar',
    code: 'email-already-exists',
  );

  static const AuthFailure weakPassword = AuthFailure(
    message: 'Password terlalu lemah',
    code: 'weak-password',
  );

  static const AuthFailure invalidEmail = AuthFailure(
    message: 'Format email tidak valid',
    code: 'invalid-email',
  );

  static const AuthFailure networkError = AuthFailure(
    message: 'Tidak ada koneksi internet',
    code: 'network-error',
  );

  static const AuthFailure timeout = AuthFailure(
    message: 'Request timeout, coba lagi',
    code: 'timeout',
  );

  static const AuthFailure unknown = AuthFailure(
    message: 'Terjadi kesalahan yang tidak diketahui',
    code: 'unknown',
  );
}

// Validation Failures
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, required super.code});
}

// Permission Failures
class PermissionFailure extends Failure {
  const PermissionFailure({required super.message, required super.code});
}
