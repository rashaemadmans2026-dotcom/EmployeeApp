import 'package:employee_project/models/employee_model.dart';
import 'package:employee_project/services/api_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../services/cache_service.dart';
import '../widgets/employee_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final employeedata apiService = employeedata();
  final CacheService cacheService = CacheService();

  List<Employee_model> employees = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadFromCache();
  }

  void loadFromCache() async {
    var cachedData = await cacheService.getEmployees();
    if (cachedData.isNotEmpty) {
      setState(() => employees = cachedData);
    }
  }

  void fetchData() async {
    setState(() => isLoading = true);
    try {
      var data = await apiService.getdata();
      setState(() {
        employees = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch data from Server")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.purple[100],
      appBar: AppBar(backgroundColor: Colors.purple,
          title: const Text("Employee Directory")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final employee = employees[index];
          return EmployeeCard(
            employee: employee,
            onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(employee: employee)));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: fetchData,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
