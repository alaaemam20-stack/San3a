class IncludedServiceEntity {
  final String id;
  final String name;
  final String description;
  final int displayOrder;

  const IncludedServiceEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.displayOrder,
  });
}

class ServiceEntity {
  final String id;
  final int categoryId;
  final String name;
  final String tagline;
  final String description;
  final String costNote;
  final String heroImage;
  final List<IncludedServiceEntity> includedServices;

  const ServiceEntity({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.tagline,
    required this.description,
    required this.costNote,
    required this.heroImage,
    required this.includedServices,
  });
}
