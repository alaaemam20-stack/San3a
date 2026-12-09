import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';

@LazySingleton(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  ProfileRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<ProfileEntity> getProfile() async {
    final user = firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'No authenticated user.',
      );
    }

    final doc = await firestore.collection('users').doc(user.uid).get();
    final data = doc.data();

    if (data == null) {
      return ProfileEntity(
        id: user.uid,
        fullName: user.displayName ?? '',
        email: user.email ?? '',
        phone: user.phoneNumber ?? '',
        photoUrl: user.photoURL,
      );
    }

    final rawPhoto = data['photoUrl']?.toString().trim();
    return ProfileEntity(
      id: user.uid,
      fullName: (data['fullName'] ?? data['name'] ?? user.displayName ?? '')
          .toString(),
      email: (data['email'] ?? user.email ?? '').toString(),
      phone: (data['phone'] ?? data['phoneNumber'] ?? '').toString(),
      photoUrl: (rawPhoto != null && rawPhoto.isNotEmpty) ? rawPhoto : null,
      address: (data['address'] ?? '').toString(),
      role: (data['role'] ?? 'customer').toString(),
    );
  }

  @override
  Future<ProfileEntity> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async {
    final user = firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'No authenticated user.',
      );
    }

    await user.updateDisplayName(fullName);

    // Only update safe profile fields; never modify role from the client.
    await firestore.collection('users').doc(user.uid).set({
      'fullName': fullName,
      'phone': phone,
      'address': address,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return getProfile();
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
