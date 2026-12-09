class UserEntity {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String? photoUrl;
  final String role;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    this.photoUrl,
    this.role = 'customer',
    this.createdAt,
    this.updatedAt,
  });
}