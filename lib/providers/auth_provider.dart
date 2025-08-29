// lib/providers/auth_provider.dart
import 'dart:convert';
import 'package:blog_app/models/user.dart';
import 'package:blog_app/storage/session_storage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  bool _isLoggedIn = false;
  String? _token;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;

  User? user;
  AuthProvider() {
    _checkAuth();
  }
  Future<void> _checkAuth() async {
    final token = await SecureStorage.getToken();

    if (token != null && token.isNotEmpty) {
      _isLoggedIn = true;
    } else {
      _isLoggedIn = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchUserProfile() async {
    try {
      final token = await SecureStorage.getToken();
      if (token == null) return;

      final url = Uri.parse("https://dummyjson.com/auth/me");
      final response = await http.get(
        url,
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        print("response.statusCode: ${response.statusCode}  ");
        print("User Profile Response: ${response.body}");
        final data = jsonDecode(response.body);
        user = User.fromJson(data);
        notifyListeners();
      } else {
        print("Failed to fetch user: ${response.body}");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://dummyjson.com/auth/login");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username, "password": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // print("Status Code: ${response.statusCode}");
        // print("Response Body: ${response.body}");

        if (data['accessToken'] != null) {
          _token = data['accessToken']; // ✅ ab correct key
          _isLoggedIn = true;

          await SecureStorage.saveToken(_token!);
          notifyListeners();
        } else {
          throw Exception("Login successful but no accessToken received");
        }
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(
          "Login failed: ${errorData['message'] ?? response.body}",
        );
      }
    } catch (e) {
      debugPrint("Login error: $e");

      // ✅ User-friendly error message
      if (e.toString().contains("Null check operator")) {
        throw Exception("Login failed: Invalid response from server");
      } else {
        rethrow;
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _token = null;
    await SecureStorage.deleteToken();
    notifyListeners();
  }

  Future<void> checkLoginStatus() async {
    String? token = await SecureStorage.getToken();
    _isLoggedIn = token != null;
    _token = token;
    notifyListeners();
  }
}
