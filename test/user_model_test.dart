import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/features/auth/data/models/user_model.dart';

void main() {
  group('UserModel', () {
    test('fromJson parses standard Firestore schema correctly', () {
      final created = DateTime(2026, 12, 1, 10, 30);
      final updated = DateTime(2026, 12, 2, 12, 0);

      final model = UserModel.fromJson({
        'fullName': 'Alaa Khaled',
        'email': 'alaa@gmail.com',
        'phone': '01000000000',
        'photoUrl': 'https://example.com/avatar.png',
        'role': 'customer',
        'createdAt': Timestamp.fromDate(created),
        'updatedAt': Timestamp.fromDate(updated),
      }, docId: 'uid_123');

      expect(model.id, 'uid_123');
      expect(model.fullName, 'Alaa Khaled');
      expect(model.email, 'alaa@gmail.com');
      expect(model.phone, '01000000000');
      expect(model.photoUrl, 'https://example.com/avatar.png');
      expect(model.role, 'customer');
      expect(model.createdAt, created);
      expect(model.updatedAt, updated);
    });

    test('fromJson safely handles legacy fields and empty values', () {
      final model = UserModel.fromJson({
        'name': 'Alaa',
        'email': 'alaa@gmail.com',
        'phoneNumber': '01111111111',
        'photoUrl': '   ',
        'createdAt': '',
        'updatedAt': '',
      }, docId: 'uid_legacy');

      expect(model.id, 'uid_legacy');
      expect(model.fullName, 'Alaa');
      expect(model.phone, '01111111111');
      expect(model.photoUrl, isNull);
      expect(model.role, 'customer');
      expect(model.createdAt, isNull);
      expect(model.updatedAt, isNull);
    });

    test('toCreateJson enforces customer role and server timestamps', () {
      const model = UserModel(
        id: 'uid_123',
        fullName: 'Alaa',
        email: 'alaa@gmail.com',
        phone: '01000000000',
        role: 'worker',
      );

      final json = model.toCreateJson();

      expect(json['fullName'], 'Alaa');
      expect(json['email'], 'alaa@gmail.com');
      expect(json['phone'], '01000000000');
      expect(json['role'], 'customer');
      expect(json['createdAt'], isA<FieldValue>());
      expect(json['updatedAt'], isA<FieldValue>());
    });
  });
}
