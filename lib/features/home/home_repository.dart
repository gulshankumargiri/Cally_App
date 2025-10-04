
import 'package:cally_app/core/endpoints.dart';

import '../../core/api_service.dart';

class HomeRepository {
  final ApiService _api = ApiService();

  Future<dynamic> fetchDashboardList(String userId) async {
    final response = await _api.get(Endpoints.list(userId));
    return response;
  }

  Future<dynamic> fetchDetail(String id) async {
    final response = await _api.get(Endpoints.listDetail(id));
    return response;
  }
}
