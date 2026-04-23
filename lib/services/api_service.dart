import 'package:dio/dio.dart';
import 'package:employee_project/models/employee_model.dart';

import 'cache_service.dart';
class employeedata {
  Dio dio = Dio();
  final CacheService cacheService = CacheService();

  getdata() async {
    try {
      var respons = await dio.get(
          "https://dummy.restapiexample.com/api/v1/employees");
      List jsonbody = respons.data['data'];
      List<Employee_model> data = jsonbody
          .map((e) => Employee_model.fromjson(e),)
          .toList();
      await cacheService.saveEmployees(data);
      return data;
    }
    catch (e) {
    throw Exception("Error fetching data");
    }}
}