
import 'package:cally_app/core/endpoints.dart';
import 'package:cally_app/features/home/model/user_call_details_model.dart';

import '../../../core/api_service.dart';

class HomeRepository {
  final ApiService _api = ApiService();

  Future<dynamic> fetchDashboardList(String userId) async {
    final response = await _api.get(Endpoints.list(userId));
    final userDetailModel = UserDetailModel.fromJson(response);
    print(userDetailModel);
    return userDetailModel;
  }

  Future<dynamic> fetchDetail(String id) async {
    final response = await _api.get(Endpoints.listDetail(id));
    // final callDetails = Calls.fromJson(response);
    return response;
  }
}
