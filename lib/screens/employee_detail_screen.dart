import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/employee.dart';
import '../providers/employee_provider.dart';

class EmployeeDetailScreen extends StatefulWidget {
  final Employee employee;

  const EmployeeDetailScreen({
    super.key,
    required this.employee,
  });

  @override
  State<EmployeeDetailScreen> createState() =>
      _EmployeeDetailScreenState();
}

class _EmployeeDetailScreenState
    extends State<EmployeeDetailScreen> { 
     final nameController = TextEditingController();
final emailController = TextEditingController();
final phoneController = TextEditingController();
final positionController = TextEditingController();
final departmentController = TextEditingController(); 
 

  @override
  Widget build(BuildContext context) {final employee = context.watch<EmployeeProvider>().employees.firstWhere(
  (e) => e.id == widget.employee.id,
);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Details"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            const SizedBox(height: 20),

            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.indigo,
              child: Text(
               employee.name[0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              employee.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: ListTile(
                leading: const Icon(Icons.email),
                title: const Text("Email"),
                subtitle: Text(employee.email),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.phone),
                title: const Text("Phone"),
                subtitle: Text(employee.phone),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.work),
                title: const Text("Designation"),
                subtitle: Text(employee.position),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.business),
                title: const Text("Department"),
                subtitle: Text(employee.department),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.fact_check),
                title: const Text("Attendance"),
                subtitle: Text(employee.attendance),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text("Attendance Date"),
                subtitle: Text(
                  employee.attendanceDate.isEmpty
                      ? "Not Marked"
                      : employee.attendanceDate,
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    icon: const Icon(Icons.edit),
    label: const Text("Edit Employee"),
    onPressed: () {

      nameController.text = employee.name;
      emailController.text = employee.email;
      phoneController.text = employee.phone;
      positionController.text = employee.position;
      departmentController.text = employee.department;

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Edit Employee"),

            content: SizedBox(
  width: 350,
  child: SingleChildScrollView(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: "Name",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: emailController,
          decoration: const InputDecoration(
            labelText: "Email",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: phoneController,
          decoration: const InputDecoration(
            labelText: "Phone",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: positionController,
          decoration: const InputDecoration(
            labelText: "Designation",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: departmentController,
          decoration: const InputDecoration(
            labelText: "Department",
            border: OutlineInputBorder(),
          ),
        ),

      ],
    ),
  ),
),

           actions: [

  TextButton(
    onPressed: () {
      Navigator.pop(context);
    },
    child: const Text("Cancel"),
  ),

  ElevatedButton.icon(
    icon: const Icon(Icons.save),
    label: const Text("Update"),
    onPressed: () async {

      Employee updatedEmployee = employee.copyWith(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        position: positionController.text.trim(),
        department: departmentController.text.trim(),
      );

      await context.read<EmployeeProvider>()
          .updateEmployee(updatedEmployee);

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Employee updated successfully"),
        ),
      );
    },
  ),
],
          );
        },
      );
    },
  ),
),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                icon: const Icon(Icons.delete),
                label: const Text("Delete Employee"),
                onPressed: () async {

                  bool? confirm =
                      await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Delete Employee"),
                        content: const Text(
                          "Are you sure you want to delete this employee?",
                        ),
                        actions: [

                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },
                            child: const Text("Cancel"),
                          ),

                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, true);
                            },
                            child: const Text("Delete"),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirm == true) {

                    Provider.of<EmployeeProvider>(
                      context,
                      listen: false,
                    ).deleteEmployee(widget.employee.id);

                    Navigator.pop(context);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}