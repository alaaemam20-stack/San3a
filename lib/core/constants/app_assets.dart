abstract final class AppAssets {
  AppAssets._();

  static const String logo = 'assets/images/logo.png';
  static const String homePromo = 'assets/images/homePhoto.png';
  static const String personalProfile =
      'assets/images/personalprofileimage.jpg';
  static const String servicesHero = 'assets/images/services.jpg';
  static const String worker1 = 'assets/images/workers/worker_1.jpg';
  static const String worker2 = 'assets/images/workers/worker_2.jpg';
  static const String worker3 = 'assets/images/workers/worker_3.png';
  static const String worker4 = 'assets/images/workers/worker_4.png';

  static const Set<String> _existingAssets = {
    logo,
    homePromo,
    personalProfile,
    servicesHero,
    worker1,
    worker2,
    worker3,
    worker4,
  };

  /// Resolves worker avatar paths from mock_backend/db.json safely.
  /// Falls back to [personalProfile] when the referenced asset is missing.
  static String resolveWorkerAvatar(String? path) {
    final trimmed = path?.trim() ?? '';
    if (trimmed.isNotEmpty && _existingAssets.contains(trimmed)) {
      return trimmed;
    }
    return personalProfile;
  }

  /// Resolves service/offer image paths safely, falling back to [servicesHero].
  static String resolveServiceImage(String? path) {
    final trimmed = path?.trim() ?? '';
    if (trimmed.isNotEmpty && _existingAssets.contains(trimmed)) {
      return trimmed;
    }
    return servicesHero;
  }
}
