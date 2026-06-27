import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/employee.dart';

class ApiService {
  static const String _baseUrl =
      "https://jsonplaceholder.typicode.com/users";

  Future<List<Employee>> fetchEmployees() async {
    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data =
            jsonDecode(response.body);

        return data.map((json) {
          return Employee(
            id: json["id"],
            name: json["name"] ?? "",
            email: json["email"] ?? "",
            phone: json["phone"] ?? "",
            position: json["company"]?["name"] ?? "Employee",
            department: json["company"]?["bs"] ?? "General",
            attendance: "Not Marked",
            attendanceDate: "",
          );
        }).toList();
      } else {
        throw Exception(
          "Failed to fetch employees (${response.statusCode})",
        );
      }
    } catch (e) {
      throw Exception(
        "Something went wrong.\n$e",
      );
    }
  }

  Future<bool> hasInternetConnection() async {
    try {
      final response = await http.get(
        Uri.parse(
          "https://jsonplaceholder.typicode.com",
        ),
      );

      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}