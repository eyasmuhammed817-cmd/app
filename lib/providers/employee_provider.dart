import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/attendance.dart';
import '../models/employee.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class EmployeeProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  final ApiService _apiService = ApiService();

  List<Employee> _employees = [];
  List<Attendance> _attendanceList = [];

  List<Employee> get employees => _employees;
  List<Attendance> get attendanceList => _attendanceList;

  EmployeeProvider() {
    loadData();
  }

  
  // Load Saved Data
  

  Future<void> loadData() async {
    _employees = await _storageService.loadEmployees();
    _attendanceList = await _storageService.loadAttendance();

    notifyListeners();
  }

 
  // Save Data
  

  Future<void> _saveEmployees() async {
    await _storageService.saveEmployees(_employees);
  }

  Future<void> _saveAttendance() async {
    await _storageService.saveAttendance(_attendanceList);
  }

  
  // API
 

  Future<void> fetchEmployees() async {
    if (_employees.isNotEmpty) return;

    _employees = await _apiService.fetchEmployees();

    await _saveEmployees();

    notifyListeners();
  }

  // Employee CRUD
 
  Future<void> addEmployee(Employee employee) async {
    _employees.add(employee);

    await _saveEmployees();

    notifyListeners();
  }

  Future<void> updateEmployee(Employee employee) async {
    int index =
        _employees.indexWhere((e) => e.id == employee.id);

    if (index != -1) {
      _employees[index] = employee;

      await _saveEmployees();

      notifyListeners();
    }
  }

  Future<void> deleteEmployee(int employeeId) async {
    _employees.removeWhere(
      (employee) => employee.id == employeeId,
    );

    _attendanceList.removeWhere(
      (attendance) =>
          attendance.employeeId == employeeId,
    );

    await _saveEmployees();
    await _saveAttendance();

    notifyListeners();
  }

  // -------------------------------
  // Search Employee
  // -------------------------------

  List<Employee> searchEmployees(String query) {
    if (query.isEmpty) {
      return _employees;
    }

    return _employees.where((employee) {
      return employee.name
              .toLowerCase()
              .contains(query.toLowerCase()) ||
          employee.email
              .toLowerCase()
              .contains(query.toLowerCase()) ||
          employee.position
              .toLowerCase()
              .contains(query.toLowerCase()) ||
          employee.department
              .toLowerCase()
              .contains(query.toLowerCase());
    }).toList();
  }

  // -------------------------------
  // Attendance
  // -------------------------------

  Future<void> markAttendance(
      int employeeId, String status) async {
    String today =
        DateFormat('dd-MM-yyyy').format(DateTime.now());

    int index = _employees.indexWhere(
      (employee) => employee.id == employeeId,
    );

    if (index == -1) return;

    Employee employee = _employees[index];

    employee.attendance = status;
    employee.attendanceDate = today;

    int historyIndex = _attendanceList.indexWhere(
      (attendance) =>
          attendance.employeeId == employeeId &&
          attendance.date == today,
    );

    if (historyIndex != -1) {
      _attendanceList[historyIndex] = Attendance(
        employeeId: employee.id,
        employeeName: employee.name,
        date: today,
        status: status,
      );
    } else {
      _attendanceList.add(
        Attendance(
          employeeId: employee.id,
          employeeName: employee.name,
          date: today,
          status: status,
        ),
      );
    }

    await _saveEmployees();
    await _saveAttendance();

    notifyListeners();
  }

  // -------------------------------
  // Statistics
  // -------------------------------

  int get employeeCount => _employees.length;

 int get presentCount {
  String today = DateFormat('dd-MM-yyyy').format(DateTime.now());

  return _attendanceList.where(
    (attendance) =>
        attendance.date == today &&
        attendance.status == "Present",
  ).length;
}

int get absentCount {
  String today = DateFormat('dd-MM-yyyy').format(DateTime.now());

  return _attendanceList.where(
    (attendance) =>
        attendance.date == today &&
        attendance.status == "Absent",
  ).length;
}

  // -------------------------------
  // Attendance History
  // -------------------------------

  List<Attendance> getAttendanceByDate(String date) {
    return _attendanceList
        .where((attendance) => attendance.date == date)
        .toList();
  }

  // -------------------------------
  // Clear Attendance
  // -------------------------------

  Future<void> clearAttendance() async {
    _attendanceList.clear();

    await _saveAttendance();

    notifyListeners();
  } }

  // -------------------------------
  