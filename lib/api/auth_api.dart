import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glowscan_app/utils/constants.dart'; // Where your baseUrl is stored

// Provider to make the ApiService available throughout the app
final authApiProvider = Provider((ref) => AuthApiService());

class AuthApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  // Method to handle email/password registration
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await _dio.post('/auth/register', data: {
        'email': email,
        'password': password,
        'firstName': firstName,
        'lastName': lastName,
      });
      return response.data; // Should contain { token, user }
    } on DioException catch (e) {
      // Forward the error message from the backend
      throw Exception(e.response?.data['message'] ?? 'Registration failed');
    }
  }

  // Method to handle email/password login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });
      return response.data; // Should contain { token, user }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Login failed');
    }
  }

  // Method to handle Google Sign-In
  // The backend will receive the Google user's details and either log them in or create an account
  Future<Map<String, dynamic>> googleLogin({
    required String email,
    required String displayName,
    String? photoUrl,
  }) async {
    try {
      final response = await _dio.post('/auth/google', data: {
        'email': email,
        'displayName': displayName,
        'photoUrl': photoUrl,
      });
      return response.data; // Should contain { token, user }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Google Sign-In failed');
    }
  }
}
