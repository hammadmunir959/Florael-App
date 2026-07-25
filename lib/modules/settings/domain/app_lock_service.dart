import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import '../data/settings_repository.dart';

/// Service to handle App Lock functionality (workflow §7.1, TR-S01)
class AppLockService {
  AppLockService(this._repository);

  final SettingsRepository _repository;
  final _secureStorage = const FlutterSecureStorage();
  final _localAuth = LocalAuthentication();

  static const _saltKey = 'app_pin_salt';

  /// Hashes a PIN using SHA-256 with a securely stored salt.
  Future<String> _hashPin(String pin) async {
    String? salt = await _secureStorage.read(key: _saltKey);
    if (salt == null) {
      // Generate a simple salt and store it (for MVP)
      salt = DateTime.now().millisecondsSinceEpoch.toString();
      await _secureStorage.write(key: _saltKey, value: salt);
    }
    final bytes = utf8.encode(pin + salt);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Sets up a new PIN.
  Future<void> setupPin(String pin) async {
    final hash = await _hashPin(pin);
    await _repository.setPinHash(hash);
  }

  /// Verifies the entered PIN against the stored hash.
  Future<bool> verifyPin(String pin) async {
    final settings = await _repository.getSettings();
    if (settings.pinHash == null) return true; // No PIN set

    final hash = await _hashPin(pin);
    return hash == settings.pinHash;
  }
  
  /// Removes the PIN and disables biometrics.
  Future<void> clearPin() async {
    await _secureStorage.delete(key: _saltKey);
    await _repository.clearPin();
  }

  /// Checks if biometrics are available on the device.
  Future<bool> isBiometricAvailable() async {
    final canAuthenticateWithBiometrics = await _localAuth.canCheckBiometrics;
    final canAuthenticate =
        canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();
    return canAuthenticate;
  }

  /// Authenticates using biometrics (Face ID / Fingerprint).
  Future<bool> authenticateBiometric() async {
    try {
      final settings = await _repository.getSettings();
      if (!settings.biometricEnabled) return false;

      return await _localAuth.authenticate(
        localizedReason: 'Unlock Florael',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }
  
  /// Enables or disables biometric authentication.
  Future<void> setBiometricEnabled(bool enabled) async {
    await _repository.setBiometricEnabled(enabled);
  }
}
