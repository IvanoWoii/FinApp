// lib/features/authentication/data/repositories/auth_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/security/secure_storage.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entiity.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final SecureStorage _secureStorage;

  AuthRepositoryImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
    required SecureStorage secureStorage,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore,
       _storage = storage,
       _secureStorage = secureStorage;

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    // TODO: implement signInWithEmailAndPassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
  }) async {
    // TODO: implement signUpWithEmailAndPassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    // TODO: implement signOut
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> forgotPassword({required String email}) async {
    // TODO: implement forgotPassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    // TODO: implement getCurrentUser
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, bool>> isUserLoggedIn() async {
    // TODO: implement isUserLoggedIn
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> sendEmailVerification() async {
    // TODO: implement sendEmailVerification
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> verifyEmail({
    required String verificationCode,
  }) async {
    // TODO: implement verifyEmail
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> sendPhoneVerification({
    required String phoneNumber,
  }) async {
    // TODO: implement sendPhoneVerification
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> verifyPhoneNumber({
    required String verificationId,
    required String smsCode,
  }) async {
    // TODO: implement verifyPhoneNumber
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    // TODO: implement changePassword
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    required UserEntity user,
  }) async {
    // TODO: implement updateProfile
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, String>> uploadProfileImage({
    required String userId,
    required String imagePath,
  }) async {
    // TODO: implement uploadProfileImage
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> refreshToken() async {
    // TODO: implement refreshToken
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    // TODO: implement deleteAccount
    throw UnimplementedError();
  }
}
