import 'package:san_aa/features/booking/domain/entity/availability_entity.dart';

class AvailabilityModel extends AvailabilityEntity {
  const AvailabilityModel({
    required super.id,
    required super.workerId,
    required super.workingDays,
    required super.dayOff,
    required super.timeSlots,
    required super.isAvailable,
  });

  factory AvailabilityModel.fromJson(Map<String, dynamic> json) {
    final days = (json['workingDays'] as List<dynamic>? ?? const [])
        .whereType<num>()
        .map((e) => e.toInt())
        .toList();
    final slots = (json['timeSlots'] as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList();

    return AvailabilityModel(
      id: json['id']?.toString() ?? '',
      workerId: (json['workerId'] as num?)?.toInt() ?? 0,
      workingDays: days,
      dayOff: (json['dayOff'] as num?)?.toInt() ?? 5,
      timeSlots: slots,
      isAvailable: json['isAvailable'] == true,
    );
  }
}
