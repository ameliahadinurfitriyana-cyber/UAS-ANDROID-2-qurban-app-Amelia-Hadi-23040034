class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String address;
  final String rtId;
  final String role;
  final String status;
  final String targetAnimalId;
  final String? createdBy;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
    required this.rtId,
    required this.role,
    required this.status,
    required this.targetAnimalId,
    this.createdBy,
  });

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? address,
    String? rtId,
    String? role,
    String? status,
    String? targetAnimalId,
    String? createdBy,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      rtId: rtId ?? this.rtId,
      role: role ?? this.role,
      status: status ?? this.status,
      targetAnimalId: targetAnimalId ?? this.targetAnimalId,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}
