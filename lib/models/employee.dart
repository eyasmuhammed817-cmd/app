class Employee {
  int id;
  String name;
  String email;
  String phone;
  String position;
  String department;

  String attendance;
  String attendanceDate;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.position,
    required this.department,
    this.attendance = "Not Marked",
    this.attendanceDate = "",
  });

  // Convert Employee to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'position': position,
      'department': department,
      'attendance': attendance,
      'attendanceDate': attendanceDate,
    };
  }

  // Create Employee from JSON
  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      position: json['position'],
      department: json['department'],
      attendance: json['attendance'] ?? "Not Marked",
      attendanceDate: json['attendanceDate'] ?? "",
    );
  }

  // Create a copy with updated values
  Employee copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? position,
    String? department,
    String? attendance,
    String? attendanceDate,
  }) {
    return Employee(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      position: position ?? this.position,
      department: department ?? this.department,
      attendance: attendance ?? this.attendance,
      attendanceDate: attendanceDate ?? this.attendanceDate,
    );
  }
}