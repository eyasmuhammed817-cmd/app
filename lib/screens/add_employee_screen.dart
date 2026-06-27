import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/employee.dart';
import '../providers/employee_provider.dart';
import '../widgets/custom_textfield.dart';

class AddEmployeeScreen extends StatefulWidget {
  const AddEmployeeScreen({super.key});

  @override
  State<AddEmployeeScreen> createState() =>
      _AddEmployeeScreenState();
}

class _AddEmployeeScreenState
    extends State<AddEmployeeScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final positionController = TextEditingController();
  final departmentController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    positionController.dispose();
    departmentController.dispose();
    super.dispose();
  }

  void saveEmployee() {
    if (_formKey.currentState!.validate()) {
      final provider =
          Provider.of<EmployeeProvider>(context, listen: false);

      final employee = Employee(
        id: DateTime.now().millisecondsSinceEpoch,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        position: positionController.text.trim(),
        department: departmentController.text.trim(),
      );

      provider.addEmployee(employee);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Employee Added Successfully"),
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Employee"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              CustomTextField(
                controller: nameController,
                label: "Name",
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Name";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: emailController,
                label: "Email",
                icon: Icons.email,
                keyboardType:
                    TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Email";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: phoneController,
                label: "Phone",
                icon: Icons.phone,
                keyboardType:
                    TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Phone";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: positionController,
                label: "Designation",
                icon: Icons.work,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Designation";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: departmentController,
                label: "Department",
                icon: Icons.business,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Department";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: saveEmployee,
                  child: const Text(
                    "Save Employee",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}