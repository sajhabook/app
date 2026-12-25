import '../config/enums.dart';

class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.phone,
    this.email = '',
    this.avatarUrl = '',
    this.defaultSalonId = '',
  });

  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String avatarUrl;
  final String defaultSalonId;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: (json['id'] ?? '').toString(),
      fullName: (json['fullName'] ?? json['full_name'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      avatarUrl: (json['avatarUrl'] ?? json['avatar_url'] ?? '').toString(),
      defaultSalonId:
          (json['defaultSalonId'] ?? json['default_salon_id'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'fullName': fullName,
        'phone': phone,
        'email': email,
        'avatarUrl': avatarUrl,
        'defaultSalonId': defaultSalonId,
      };
}

class UserMembership {
  const UserMembership({
    required this.salonId,
    required this.salonName,
    required this.slug,
    required this.role,
    required this.status,
    required this.businessType,
  });

  final String salonId;
  final String salonName;
  final String slug;
  final SalonRole role;
  final String status;
  final String businessType;

  factory UserMembership.fromJson(Map<String, dynamic> json) {
    return UserMembership(
      salonId: (json['salonId'] ?? '').toString(),
      salonName: (json['salonName'] ?? '').toString(),
      slug: (json['slug'] ?? '').toString(),
      role: SalonRole.fromString(json['role']?.toString()),
      status: (json['status'] ?? 'active').toString(),
      businessType: (json['businessType'] ?? 'other').toString(),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'salonId': salonId,
        'salonName': salonName,
        'slug': slug,
        'role': role.value,
        'status': status,
        'businessType': businessType,
      };
}

class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.userId,
    required this.phone,
    this.fullName = '',
    this.email = '',
    this.activeSalonId,
    this.refreshToken,
  });

  final String accessToken;
  final String userId;
  final String phone;
  final String fullName;
  final String email;
  final String? activeSalonId;
  final String? refreshToken;

  AuthSession copyWith({
    String? accessToken,
    String? userId,
    String? phone,
    String? fullName,
    String? email,
    String? activeSalonId,
    String? refreshToken,
  }) {
    return AuthSession(
      accessToken: accessToken ?? this.accessToken,
      userId: userId ?? this.userId,
      phone: phone ?? this.phone,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      activeSalonId: activeSalonId ?? this.activeSalonId,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }
}
