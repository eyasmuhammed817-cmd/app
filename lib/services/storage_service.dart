import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/employee.dart';
import '../models/attendance.dart';

class StorageService {
  static const String _employeeKey = "employees";
  static const String _attendanceKey = "attendance";
  static const String _loginKey = "isLoggedIn";

  // ==========================
  // Login
  // ==========================

  Future<void> saveLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, value);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loginKey) ?? false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, false);
  }

  // ==========================
  // Employee
  // ==========================

  Future<void> saveEmployees(List<Employee> employees) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> employeeData = employees
        .map((employee) => jsonEncode(employee.toJson()))
        .toList();

    await prefs.setStringList(_employeeKey, employeeData);
  }

  Future<List<Employee>> loadEmployees() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String>? data =
        prefs.getStringList(_employeeKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    return data
        .map((item) => Employee.fromJson(jsonDecode(item)))
        .toList();
  }

  // ==========================
  // Attendance
  // ==========================

  Future<void> saveAttendance(
      List<Attendance> attendanceList) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> attendanceData = attendanceList
        .map((attendance) => jsonEncode(attendance.toJson()))
        .toList();

    await prefs.setStringList(
      _attendanceKey,
      attendanceData,
    );
  }

  Future<List<Attendance>> loadAttendance() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String>? data =
        prefs.getStringList(_attendanceKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    return data
        .map((item) => Attendance.fromJson(jsonDecode(item)))
        .toList();
  }

  // ==========================
  // Clear Methods
  // ==========================

  Future<void> clearEmployees() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_employeeKey);
  }

  Future<void> clearAttendance() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_attendanceKey);
  }

  Future<void> clearLogin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loginKey);
  }

  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}