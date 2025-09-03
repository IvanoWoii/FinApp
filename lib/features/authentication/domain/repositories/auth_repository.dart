// lib/features/authentication/domain/repositories/auth_repository.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entiity.dart';

abstract class AuthRepository {
  // Authentication methods
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
  });

  Future<Either<Failure, void>> signOut();

  Future<Either<Failure, void>> forgotPassword({required String email});

  Future<Either<Failure, UserEntity?>> getCurrentUser();

  Future<Either<Failure, bool>> isUserLoggedIn();

  // Email verification
  Future<Either<Failure, void>> sendEmailVerification();

  Future<Either<Failure, void>> verifyEmail({required String verificationCode});

  // Phone verification
  Future<Either<Failure, void>> sendPhoneVerification({
    required String phoneNumber,
  });

  Future<Either<Failure, void>> verifyPhoneNumber({
    required String verificationId,
    required String smsCode,
  });

  // Password operations
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  // Profile operations
  Future<Either<Failure, UserEntity>> updateProfile({required UserEntity user});

  Future<Either<Failure, String>> uploadProfileImage({
    required String userId,
    required String imagePath,
  });

  // Token operations
  Future<Either<Failure, void>> refreshToken();

  // Account deletion
  Future<Either<Failure, void>> deleteAccount();
}
