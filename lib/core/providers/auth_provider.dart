import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:glowscan_app/api/auth_api.dart';
import 'package:glowscan_app/core/models/user.dart';
import 'package:glowscan_app/core/providers/user_data_provider.dart';
import 'package:glowscan_app/core/services/secure_storage_service.dart';

final authProvider = StateNotifierProvider<AuthProvider, bool>((ref) {
  return AuthProvider(ref);
});

class AuthProvider extends StateNotifier<bool> {
  final Ref _ref;
  AuthProvider(this._ref) : super(false);

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    clientId: kIsWeb
        ? '864175857888-04gfmni31urj82qs1bbk75tatu01mk22.apps.googleusercontent.com'
        : null, // ✅ Your actual web client ID here
  );

  Future<void> checkAuthStatus() async {
    final token = await _ref.read(secureStorageServiceProvider).getToken();
    if (token != null) {
      // In real-world: call /api/users/me to validate and fetch profile
      state = true;
    } else {
      state = false;
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return false;

      // Send Google user data to backend to get token and user info
      final response = await _ref.read(authApiProvider).googleLogin(
            email: googleUser.email,
            displayName: googleUser.displayName ?? 'GlowScan User',
            photoUrl: googleUser.photoUrl,
          );

      await _ref
          .read(secureStorageServiceProvider)
          .saveToken(response['token']);
      _ref.read(userProvider.notifier).state = User.fromJson(response['user']);

      state = true;
      return true;
    } catch (error) {
      print('Google Sign-In Error: $error');
      state = false;
      return false;
    }
  }

  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _ref.read(authApiProvider).login(
            email: email,
            password: password,
          );
      await _ref
          .read(secureStorageServiceProvider)
          .saveToken(response['token']);
      _ref.read(userProvider.notifier).state = User.fromJson(response['user']);

      state = true;
      return true;
    } catch (error) {
      print('Email Sign-In Error: $error');
      state = false;
      return false;
    }
  }

  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await _ref.read(authApiProvider).register(
            email: email,
            password: password,
            firstName: firstName,
            lastName: lastName,
          );
      await _ref
          .read(secureStorageServiceProvider)
          .saveToken(response['token']);
      _ref.read(userProvider.notifier).state = User.fromJson(response['user']);

      state = true;
      return true;
    } catch (error) {
      print('Sign-Up Error: $error');
      state = false;
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.disconnect();
    } catch (_) {}

    await _googleSignIn.signOut();
    await _ref.read(secureStorageServiceProvider).deleteToken();
    _ref.read(userProvider.notifier).state = null;
    state = false;
  }
}
