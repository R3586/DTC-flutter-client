import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/secure_storage.dart';
import '../models/auth_tokens.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService api;
  final SecureStorage storage;
  bool _authenticated = false;
  bool get isAuthenticated => _authenticated;

  AuthProvider({required this.api, required this.storage});

  Future<String?> login(String email, String password) async {
    final res = await api.postJson('/auth/login', {'email': email, 'password': password});
    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final tokens = AuthTokens.fromJson(json);
      await storage.saveTokens(tokens.accessToken, tokens.refreshToken);
      _authenticated = true;
      notifyListeners();
      return null;
    } else {
      return jsonDecode(res.body)['detail'] ?? 'Error en login';
    }
  }

  Future<String?> register(Map<String,dynamic> body) async {
    final res = await api.postJson('/auth/register', body);
    if (res.statusCode == 201) {
      final json = jsonDecode(res.body);
      final tokens = AuthTokens.fromJson(json);
      await storage.saveTokens(tokens.accessToken, tokens.refreshToken);
      _authenticated = true;
      notifyListeners();
      return null;
    } else {
      return jsonDecode(res.body)['detail'] ?? 'Error en registro';
    }
  }

  Future<void> logout() async {
    await api.postJson('/auth/logout', {});
    await storage.clear();
    _authenticated = false;
    notifyListeners();
  }

  Future<void> tryAutoLogin() async {
    final token = await storage.getAccessToken();
    if (token != null) {
      _authenticated = true;
      notifyListeners();
    }
  }
}
