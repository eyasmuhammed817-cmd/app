import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/employee.dart';
import '../providers/employee_provider.dart';
import '../widgets/employee_card.dart';
import 'add_employee_screen.dart';
import 'employee_detail_screen.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() =>
      _EmployeeListScreenState();
}

class _EmployeeListScreenState
    extends State<EmployeeListScreen> {

  final TextEditingController searchController =
      TextEditingController();

  List<Employee> filteredEmployees = [];

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final provider =
          Provider.of<EmployeeProvider>(
        context,
        listen: false,
      );

      filteredEmployees = provider.employees;

      setState(() {});
    });
  }

  void searchEmployee(String value) {
    final provider =
        Provider.of<EmployeeProvider>(
      context,
      listen: false,
    );

    setState(() {
      filteredEmployees =
          provider.searchEmployees(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<EmployeeProvider>(context);

    if (searchController.text.isEmpty) {
      filteredEmployees = provider.employees;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Employees"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddEmployeeScreen(),
            ),
          );
        },
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              onChanged: searchEmployee,
              decoration: InputDecoration(
                hintText: "Search Employee",
                prefixIcon:
                    const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          Expanded(
            child: filteredEmployees.isEmpty
                ? const Center(
                    child: Text(
                      "No Employees Found",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount:
                        filteredEmployees.length,
                    itemBuilder:
                        (context, index) {

                      Employee employee =
                          filteredEmployees[index];

                      return EmployeeCard(
                        employee: employee,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EmployeeDetailScreen(
                                employee:
                                    employee,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}