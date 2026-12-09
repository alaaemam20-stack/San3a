import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:san_aa/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.phone,
    super.photoUrl,
    super.role = 'customer',
    super.createdAt,
    super.updatedAt,
  });

  factory UserModel.fromFirebaseUser(User user, {String phone = ''}) {
    return UserModel(
      id: user.uid,
      fullName: user.displayName ?? '',
      email: user.email ?? '',
      phone: phone.isNotEmpty ? phone : (user.phoneNumber ?? ''),
      photoUrl: user.photoURL,
      role: 'customer',
    );
  }

  factory UserModel.fromJson(
    Map<String, dynamic> json, {
    String? docId,
  }) {
    final rawRole = json['role']?.toString().trim();
    final rawPhoto = json['photoUrl']?.toString().trim();

    return UserModel(
      id: docId ?? json['id']?.toString() ?? '',
      fullName: (json['fullName'] ?? json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? json['phoneNumber'] ?? '').toString(),
      photoUrl: (rawPhoto != null && rawPhoto.isNotEmpty) ? rawPhoto : null,
      role: (rawRole != null && rawRole.isNotEmpty) ? rawRole : 'customer',
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
    );
  }

  /// Payload used when creating a user profile in Firestore.
  /// Role is always enforced as 'customer' on client-side registration.
  Map<String, dynamic> toCreateJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'photoUrl': photoUrl,
      'role': 'customer',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'photoUrl': photoUrl,
      'role': role,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      fullName: fullName,
      email: email,
      phone: phone,
      photoUrl: photoUrl,
      role: role,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  static DateTime? _parseDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String && value.trim().isNotEmpty) {
      return DateTime.tryParse(value.trim());
    }
    return null;
  }
}