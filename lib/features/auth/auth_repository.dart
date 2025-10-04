// simple repo wrapper for auth endpoints
import '../../core/api_service.dart';
import '../../core/endpoints.dart';

class AuthRepository {
  final ApiService _api = ApiService();

  Future<dynamic> register(Map<String, dynamic> body) async {
    return await _api.post(Endpoints.register, body);
  }

  Future<dynamic> sendOtp(Map<String, dynamic> body) async {
    return await _api.post(Endpoints.sendOtp, body);
  }

  Future<dynamic> verifyOtp(Map<String, dynamic> body) async {
    return await _api.post(Endpoints.verifyOtp, body);
  }

  Future<dynamic> login(Map<String, dynamic> body) async {
    return await _api.post(Endpoints.login, body);
  }
}
