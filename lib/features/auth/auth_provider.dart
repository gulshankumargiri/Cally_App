import 'package:flutter/material.dart';
import 'auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  bool loading = false;
  String? token;
  String? userId;
  Map<String, dynamic>? lastResponse;
  Map<String, dynamic>? user; 

  void _setLoading(bool v) { loading = v; notifyListeners(); }

  Future<Map<String, dynamic>> register(String name, String email, String password,String whatsapp ,String phone) async {
    _setLoading(true);
    try {
      final res = await _repo.register({
        "name": name,
        "email": email,
        "password": password,
        "whatsapp": whatsapp,
        "phone": phone,
      });
      lastResponse = res;
      notifyListeners();
      return {
        'success': true,
        'message': res['message'] ?? '',
      };
    }

    finally {
      _setLoading(false);
    }
  }

  Future<Map<String, dynamic>> sendOtp(String phoneOrEmail) async {
    _setLoading(true);
    try {
      final res = await _repo.sendOtp({"phone": phoneOrEmail});
      lastResponse = res;
      return res;
    } finally {
      _setLoading(false);
    }
  }

  Future<Map<String, dynamic>> verifyOtp(String phoneOrEmail, String otp) async {
    _setLoading(true);
    try {
      final res = await _repo.verifyOtp({"phone": phoneOrEmail, "otp": otp});
      if (res != null && res['token'] != null) {
        token = res['token'].toString();
        userId = res['userId']?.toString();
      }
      lastResponse = res;
      return res;
    } finally {
      _setLoading(false);
    }
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    _setLoading(true);
    try {
      final res = await _repo.login({"email": email, "password": password});

      if (res != null && res['user'] != null) {
        userId = res['user']['_id']?.toString();
        user = res['user'];
        token = res['token']?.toString();

        lastResponse = res;
        notifyListeners();

        return {
          'success': true,
          'message': res['message'] ?? '',
          'userId': userId,
          'token': token,
          'user': user,
        };
      }

      lastResponse = res;
      return {
        'success': false,
        'message': res?['message'] ?? 'Login failed',
      };
    } finally {
      _setLoading(false);
    }
  }

  }
