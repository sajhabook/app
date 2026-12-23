import '../config/enums.dart';

class Customer {
  const Customer({
    required this.id,
    required this.fullName,
    required this.phone,
    this.email = '',
    this.notes = '',
    this.visitCount = 0,
  });

  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String notes;
  final int visitCount;

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: (json['id'] ?? '').toString(),
      fullName: (json['fullName'] ?? json['name'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      notes: (json['notes'] ?? '').toString(),
      visitCount: (json['visitCount'] as num?)?.toInt() ?? 0,
    );
  }
}

class Appointment {
  const Appointment({
    required this.id,
    required this.customerName,
    required this.serviceName,
    required this.startTime,
    required this.status,
    this.customerId = '',
    this.staffName = '',
    this.branchName = '',
    this.price = 0,
    this.notes = '',
  });

  final String id;
  final String customerId;
  final String customerName;
  final String serviceName;
  final String staffName;
  final String branchName;
  final String startTime;
  final AppointmentStatus status;
  final double price;
  final String notes;

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: (json['id'] ?? '').toString(),
      customerId: (json['customerId'] ?? '').toString(),
      customerName: (json['customerName'] ?? '').toString(),
      serviceName: (json['serviceName'] ?? '').toString(),
      staffName: (json['staffName'] ?? '').toString(),
      branchName: (json['branchName'] ?? '').toString(),
      startTime: (json['startTime'] ?? json['scheduledAt'] ?? '').toString(),
      status: AppointmentStatus.fromString(json['status']?.toString()),
      price: (json['price'] as num?)?.toDouble() ?? 0,
      notes: (json['notes'] ?? '').toString(),
    );
  }
}

class CreateAppointmentPayload {
  const CreateAppointmentPayload({
    required this.branchId,
    required this.customerId,
    required this.serviceIds,
    required this.startTime,
    this.staffId,
    this.notes,
  });

  final String branchId;
  final String customerId;
  final List<String> serviceIds;
  final String startTime;
  final String? staffId;
  final String? notes;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'branchId': branchId,
        'customerId': customerId,
        'serviceIds': serviceIds,
        'startTime': startTime,
        if (staffId != null && staffId!.isNotEmpty) 'staffId': staffId,
        if (notes != null && notes!.isNotEmpty) 'notes': notes,
      };
}
