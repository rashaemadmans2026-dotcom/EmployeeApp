class Employee_model {
  final String employee_age;

  final String employee_salary;
  final String employee_name;
  final String id;

  Employee_model(
      {required this.employee_age, required this.employee_salary, required this.employee_name, required this.id});

  factory Employee_model.fromjson(Map<String, dynamic>json){
    return Employee_model(employee_age: json["employee_age"].toString(),
        employee_salary: json['employee_salary'].toString(),
        employee_name: json['employee_name'], id: json['id'].toString());
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employee_name': employee_name,
      'employee_salary': employee_salary,
      'employee_age': employee_age,
    };
  }
}