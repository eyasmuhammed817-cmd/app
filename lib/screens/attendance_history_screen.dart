import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/attendance.dart';
import '../providers/employee_provider.dart';

class AttendanceHistoryScreen extends StatefulWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  State<AttendanceHistoryScreen> createState() =>
      _AttendanceHistoryScreenState();
}

class _AttendanceHistoryScreenState
    extends State<AttendanceHistoryScreen> {

  String selectedMonth = "All";

  final List<String> months = [
    "All",
    "01",
    "02",
    "03",
    "04",
    "05",
    "06",
    "07",
    "08",
    "09",
    "10",
    "11",
    "12",
  ];

  @override
  Widget build(BuildContext context) {

    final provider =
        Provider.of<EmployeeProvider>(context);

    List<Attendance> attendanceList =
        provider.attendanceList;

    if (selectedMonth != "All") {
      attendanceList = attendanceList.where((attendance) {
        return attendance.date.split("-")[1] ==
            selectedMonth;
      }).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance History"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(15),
            child: DropdownButtonFormField<String>(
              value: selectedMonth,
              decoration: const InputDecoration(
                labelText: "Filter by Month",
                border: OutlineInputBorder(),
              ),
              items: months.map((month) {
                return DropdownMenuItem(
                  value: month,
                  child: Text(
                    month == "All"
                        ? "All Months"
                        : month,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedMonth = value!;
                });
              },
            ),
          ),

          Expanded(
            child: attendanceList.isEmpty
                ? const Center(
                    child: Text(
                      "No Attendance History",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount:
                        attendanceList.length,
                    itemBuilder:
                        (context, index) {

                      Attendance attendance =
                          attendanceList[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(

                          leading: CircleAvatar(
                            backgroundColor:
                                attendance.status ==
                                        "Present"
                                    ? Colors.green
                                    : Colors.red,
                            child: Icon(
                              attendance.status ==
                                      "Present"
                                  ? Icons.check
                                  : Icons.close,
                              color: Colors.white,
                            ),
                          ),

                          title: Text(
                            attendance.employeeName,
                          ),

                          subtitle: Text(
                            attendance.date,
                          ),

                          trailing: Text(
                            attendance.status,
                            style: TextStyle(
                              color:
                                  attendance.status ==
                                          "Present"
                                      ? Colors.green
                                      : Colors.red,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}