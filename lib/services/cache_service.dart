import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/employee_model.dart';

class CacheService {
  final String cacheKey = "employees_cache";

  Future<void> saveEmployees(List<Employee_model> employees) async {
    final prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(employees.map((e) => e.toJson()).toList());
    await prefs.setString(cacheKey, jsonString);
  }

  Future<List<Employee_model>> getEmployees() async {
    final prefs = await SharedPreferences.getInstance();
    String? cachedData = prefs.getString(cacheKey);

    if (cachedData != null) {
      List decodedList = jsonDecode(cachedData);
      return decodedList.map((item) => Employee_model.fromjson(item)).toList();
    }
    return [];
  }
}