import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/employee.dart';
import '../providers/employee_provider.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() =>
      _AttendanceScreenState();
}

class _AttendanceScreenState
    extends State<AttendanceScreen> {

  final Map<int, String> attendance = {};

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployeeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
      ),

      body: provider.employees.isEmpty
          ? const Center(
              child: Text(
                "No Employees Available",
                style: TextStyle(fontSize: 18),
              ),
            )
          : Column(
              children: [

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Mark Today's Attendance",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.employees.length,
                    itemBuilder: (context, index) {

                      Employee employee =
                          provider.employees[index];

                      attendance.putIfAbsent(
                        employee.id,
                        () => employee.attendance,
                      );

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: Padding(
                          padding:
                              const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Text(
                                employee.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              Text(
                                employee.position,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [

                                  Expanded(
                                    child: RadioListTile<String>(
                                      title:
                                          const Text("Present"),
                                      value: "Present",
                                      groupValue:
                                          attendance[employee.id],
                                      onChanged: (value) {
                                        setState(() {
                                          attendance[
                                                  employee.id] =
                                              value!;
                                        });
                                      },
                                    ),
                                  ),

                                  Expanded(
                                    child: RadioListTile<String>(
                                      title:
                                          const Text("Absent"),
                                      value: "Absent",
                                      groupValue:
                                          attendance[employee.id],
                                      onChanged: (value) {
                                        setState(() {
                                          attendance[
                                                  employee.id] =
                                              value!;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      child: const Text(
                        "Save Attendance",
                        style: TextStyle(fontSize: 18),
                      ),
                      onPressed: () async {

                        for (Employee employee
                            in provider.employees) {

                          String status =
                              attendance[employee.id] ??
                                  "Absent";

                          await provider.markAttendance(
                            employee.id,
                            status,
                          );
                        }

                        if (!mounted) return;

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Attendance Saved Successfully",
                            ),
                          ),
                        );

                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}