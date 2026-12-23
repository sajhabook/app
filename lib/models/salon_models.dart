class Salon {
  const Salon({
    required this.id,
    required this.name,
    required this.slug,
    this.businessType = 'salon',
    this.status = 'active',
    this.phone = '',
    this.address = '',
  });

  final String id;
  final String name;
  final String slug;
  final String businessType;
  final String status;
  final String phone;
  final String address;

  factory Salon.fromJson(Map<String, dynamic> json) {
    return Salon(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      slug: (json['slug'] ?? '').toString(),
      businessType: (json['businessType'] ?? 'salon').toString(),
      status: (json['status'] ?? 'active').toString(),
      phone: (json['phone'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
    );
  }
}

class Branch {
  const Branch({
    required this.id,
    required this.salonId,
    required this.name,
    this.address = '',
    this.phone = '',
    this.isActive = true,
  });

  final String id;
  final String salonId;
  final String name;
  final String address;
  final String phone;
  final bool isActive;

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: (json['id'] ?? '').toString(),
      salonId: (json['salonId'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      isActive: json['isActive'] != false,
    );
  }
}

class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.name,
    required this.price,
    required this.durationMinutes,
    this.categoryName = '',
    this.isActive = true,
  });

  final String id;
  final String name;
  final double price;
  final int durationMinutes;
  final String categoryName;
  final bool isActive;

  factory ServiceItem.fromJson(Map<String, dynamic> json) {
    return ServiceItem(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      price: (json['price'] as num?)?.toDouble() ?? 0,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 30,
      categoryName: (json['categoryName'] ?? '').toString(),
      isActive: json['isActive'] != false,
    );
  }
}

class StaffMember {
  const StaffMember({
    required this.id,
    required this.fullName,
    this.role = 'staff',
    this.phone = '',
    this.isActive = true,
  });

  final String id;
  final String fullName;
  final String role;
  final String phone;
  final bool isActive;

  factory StaffMember.fromJson(Map<String, dynamic> json) {
    return StaffMember(
      id: (json['id'] ?? '').toString(),
      fullName: (json['fullName'] ?? json['name'] ?? '').toString(),
      role: (json['role'] ?? 'staff').toString(),
      phone: (json['phone'] ?? '').toString(),
      isActive: json['isActive'] != false,
    );
  }
}
