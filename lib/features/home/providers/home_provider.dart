import 'package:flutter/material.dart';
import '../home_Repository/home_repository.dart';

class HomeProvider extends ChangeNotifier {
  final HomeRepository _repo = HomeRepository();

  bool isLoading = false;
  List<dynamic> calls = [];
  Map<String, dynamic>? detail;

  Future<void> loadDashboard(String userId) async {
    isLoading = true;
    notifyListeners();
    try {
      final res = await _repo.fetchDashboardList(userId);
      calls = res['data'] ?? [];
    } catch (e) {
      debugPrint("Error: $e");
    }
    isLoading = false; 
    notifyListeners();
  }

  Future<void> loadDetail(String id) async {
    isLoading = true;
    notifyListeners();
    try {
      detail = await _repo.fetchDetail(id);
    } catch (e) {
      debugPrint("Error not getting any details: $e");
    }
    isLoading = false;
    notifyListeners();
  }
}
