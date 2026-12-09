class AvailabilityEntity {
  final String id;
  final int workerId;
  final List<int> workingDays;
  final int dayOff;
  final List<String> timeSlots;
  final bool isAvailable;

  const AvailabilityEntity({
    required this.id,
    required this.workerId,
    required this.workingDays,
    required this.dayOff,
    required this.timeSlots,
    required this.isAvailable,
  });
}
