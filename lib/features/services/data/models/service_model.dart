import 'package:san_aa/features/services/domain/entity/service_entity.dart';

class IncludedServiceModel extends IncludedServiceEntity {
  const IncludedServiceModel({
    required super.id,
    required super.name,
    required super.description,
    required super.displayOrder,
  });

  factory IncludedServiceModel.fromJson(Map<String, dynamic> json) {
    return IncludedServiceModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
    );
  }
}

class ServiceModel extends ServiceEntity {
  const ServiceModel({
    required super.id,
    required super.categoryId,
    required super.name,
    required super.tagline,
    required super.description,
    required super.costNote,
    required super.heroImage,
    required super.includedServices,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    final rawIncluded = json['includedServices'] as List<dynamic>? ?? const [];
    final included =
        rawIncluded
            .whereType<Map<String, dynamic>>()
            .map(IncludedServiceModel.fromJson)
            .toList()
          ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));

    return ServiceModel(
      id: json['id']?.toString() ?? '',
      categoryId: (json['categoryId'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      tagline: json['tagline']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      costNote: json['costNote']?.toString() ?? '',
      heroImage: json['heroImage']?.toString() ?? '',
      includedServices: included,
    );
  }
}
