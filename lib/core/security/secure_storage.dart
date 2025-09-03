// lib/core/security/secure_storage.dart

import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../error/exceptions.dart';

class SecureStorage {
  static SecureStorage? _instance;
  static SecureStorage get instance => _instance ??= SecureStorage._internal();

  SecureStorage._internal();

  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
      preferencesKeyPrefix: 'fintech_',
      sharedPreferencesName: 'fintech_secure_prefs',
      resetOnError: true,
    ),
    iOptions: IOSOptions(
      groupId: 'group.com.fintech.app',
      accountName: 'fintech_keychain',
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // Keys untuk storage
  static const String _keyAccessToken = 'access_token';
  static const String _keyRefreshToken = 'refresh_token';
  static const String _keyUserId = 'user_id';
  static const String _keyUserData = 'user_data';
  static const String _keyBiometricEnabled = 'biometric_enabled';
  static const String _keyPinHash = 'pin_hash';
  static const String _keyDeviceId = 'device_id';

  // Access Token Operations
  Future<void> saveAccessToken(String token) async {
    try {
      await _secureStorage.write(key: _keyAccessToken, value: token);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan access token',
        code: 'save_token_failed',
      );
    }
  }

  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.read(key: _keyAccessToken);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal membaca access token',
        code: 'read_token_failed',
      );
    }
  }

  Future<void> deleteAccessToken() async {
    try {
      await _secureStorage.delete(key: _keyAccessToken);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menghapus access token',
        code: 'delete_token_failed',
      );
    }
  }

  // Refresh Token Operations
  Future<void> saveRefreshToken(String token) async {
    try {
      await _secureStorage.write(key: _keyRefreshToken, value: token);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan refresh token',
        code: 'save_refresh_token_failed',
      );
    }
  }

  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: _keyRefreshToken);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal membaca refresh token',
        code: 'read_refresh_token_failed',
      );
    }
  }

  // User ID Operations
  Future<void> saveUserId(String userId) async {
    try {
      await _secureStorage.write(key: _keyUserId, value: userId);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan user ID',
        code: 'save_user_id_failed',
      );
    }
  }

  Future<String?> getUserId() async {
    try {
      return await _secureStorage.read(key: _keyUserId);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal membaca user ID',
        code: 'read_user_id_failed',
      );
    }
  }

  // User Data Operations
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    try {
      final jsonString = jsonEncode(userData);
      await _secureStorage.write(key: _keyUserData, value: jsonString);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan data user',
        code: 'save_user_data_failed',
      );
    }
  }

  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final jsonString = await _secureStorage.read(key: _keyUserData);
      if (jsonString == null) return null;
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      throw const CacheException(
        message: 'Gagal membaca data user',
        code: 'read_user_data_failed',
      );
    }
  }

  // Biometric Settings
  Future<void> setBiometricEnabled(bool enabled) async {
    try {
      await _secureStorage.write(
        key: _keyBiometricEnabled,
        value: enabled.toString(),
      );
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan pengaturan biometric',
        code: 'save_biometric_setting_failed',
      );
    }
  }

  Future<bool> isBiometricEnabled() async {
    try {
      final value = await _secureStorage.read(key: _keyBiometricEnabled);
      return value == 'true';
    } catch (e) {
      return false;
    }
  }

  // PIN Operations
  Future<void> savePinHash(String pinHash) async {
    try {
      await _secureStorage.write(key: _keyPinHash, value: pinHash);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan PIN',
        code: 'save_pin_failed',
      );
    }
  }

  Future<String?> getPinHash() async {
    try {
      return await _secureStorage.read(key: _keyPinHash);
    } catch (e) {
      return null;
    }
  }

  // Device ID
  Future<void> saveDeviceId(String deviceId) async {
    try {
      await _secureStorage.write(key: _keyDeviceId, value: deviceId);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menyimpan device ID',
        code: 'save_device_id_failed',
      );
    }
  }

  Future<String?> getDeviceId() async {
    try {
      return await _secureStorage.read(key: _keyDeviceId);
    } catch (e) {
      return null;
    }
  }

  // Clear all data
  Future<void> clearAll() async {
    try {
      await _secureStorage.deleteAll();
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menghapus semua data',
        code: 'clear_all_failed',
      );
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    try {
      final token = await getAccessToken();
      final userId = await getUserId();
      return token != null && userId != null;
    } catch (e) {
      return false;
    }
  }

  // Clear auth data only
  Future<void> clearAuthData() async {
    try {
      await Future.wait([
        deleteAccessToken(),
        _secureStorage.delete(key: _keyRefreshToken),
        _secureStorage.delete(key: _keyUserId),
        _secureStorage.delete(key: _keyUserData),
      ]);
    } catch (e) {
      throw const CacheException(
        message: 'Gagal menghapus data authentication',
        code: 'clear_auth_data_failed',
      );
    }
  }
}
