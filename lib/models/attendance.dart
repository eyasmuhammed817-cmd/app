class Attendance {
  int employeeId;
  String employeeName;
  String date;
  String status;

  Attendance({
    required this.employeeId,
    required this.employeeName,
    required this.date,
    required this.status,
  });

  // Convert Attendance to JSON
  Map<String, dynamic> toJson() {
    return {
      'employeeId': employeeId,
      'employeeName': employeeName,
      'date': date,
      'status': status,
    };
  }

  // Convert JSON to Attendance
  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      employeeId: json['employeeId'],
      employeeName: json['employeeName'],
      date: json['date'],
      status: json['status'],
    );
  }

  // Copy Attendance with updated values
  Attendance copyWith({
    int? employeeId,
    String? employeeName,
    String? date,
    String? status,
  }) {
    return Attendance(
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      date: date ?? this.date,
      status: status ?? this.status,
    );
  }
}