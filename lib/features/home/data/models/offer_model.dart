import 'package:san_aa/features/home/domain/entity/offer_entity.dart';

class OfferModel extends OfferEntity {
  const OfferModel({
    required super.id,
    required super.title,
    required super.description,
    required super.discountPercent,
    required super.ctaLabel,
    required super.image,
    required super.isActive,
    required super.displayOrder,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      discountPercent: (json['discountPercent'] as num?)?.toInt() ?? 0,
      ctaLabel: json['ctaLabel']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      isActive: json['isActive'] == true,
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
    );
  }
}
