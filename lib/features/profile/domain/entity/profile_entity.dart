class ProfileEntity {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String? photoUrl;
  final String address;
  final String role;

  const ProfileEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    this.photoUrl,
    this.address = '',
    this.role = 'customer',
  });

  ProfileEntity copyWith({String? fullName, String? phone, String? address}) {
    return ProfileEntity(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email,
      phone: phone ?? this.phone,
      photoUrl: photoUrl,
      address: address ?? this.address,
      role: role,
    );
  }
}
