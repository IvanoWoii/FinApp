// lib/core/error/exceptions.dart

class ServerException implements Exception {
  final String message;
  final String code;

  const ServerException({required this.message, required this.code});

  @override
  String toString() => 'ServerException(message: $message, code: $code)';
}

class CacheException implements Exception {
  final String message;
  final String code;

  const CacheException({required this.message, required this.code});

  @override
  String toString() => 'CacheException(message: $message, code: $code)';
}

class NetworkException implements Exception {
  final String message;
  final String code;

  const NetworkException({required this.message, required this.code});

  @override
  String toString() => 'NetworkException(message: $message, code: $code)';
}

class AuthException implements Exception {
  final String message;
  final String code;

  const AuthException({required this.message, required this.code});

  @override
  String toString() => 'AuthException(message: $message, code: $code)';

  // Factory methods untuk Firebase Auth errors
  factory AuthException.fromFirebaseAuthException(Exception exception) {
    final errorCode = _getErrorCode(exception.toString());

    switch (errorCode) {
      case 'user-not-found':
        return const AuthException(
          message: 'User tidak ditemukan',
          code: 'user-not-found',
        );
      case 'wrong-password':
        return const AuthException(
          message: 'Password salah',
          code: 'wrong-password',
        );
      case 'email-already-in-use':
        return const AuthException(
          message: 'Email sudah terdaftar',
          code: 'email-already-in-use',
        );
      case 'weak-password':
        return const AuthException(
          message: 'Password terlalu lemah (minimal 6 karakter)',
          code: 'weak-password',
        );
      case 'invalid-email':
        return const AuthException(
          message: 'Format email tidak valid',
          code: 'invalid-email',
        );
      case 'user-disabled':
        return const AuthException(
          message: 'Akun telah dinonaktifkan',
          code: 'user-disabled',
        );
      case 'too-many-requests':
        return const AuthException(
          message: 'Terlalu banyak percobaan, coba lagi nanti',
          code: 'too-many-requests',
        );
      case 'network-request-failed':
        return const AuthException(
          message: 'Tidak ada koneksi internet',
          code: 'network-request-failed',
        );
      default:
        return const AuthException(
          message: 'Terjadi kesalahan yang tidak diketahui',
          code: 'unknown',
        );
    }
  }

  static String _getErrorCode(String errorString) {
    // Extract error code from Firebase exception string
    final regex = RegExp(r'\[(.*?)\]');
    final match = regex.firstMatch(errorString);
    if (match != null) {
      return match.group(1)?.split('/').last ?? 'unknown';
    }
    return 'unknown';
  }
}

class ValidationException implements Exception {
  final String message;
  final String field;

  const ValidationException({required this.message, required this.field});

  @override
  String toString() => 'ValidationException(field: $field, message: $message)';
}
