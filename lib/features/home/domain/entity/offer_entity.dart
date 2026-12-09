class OfferEntity {
  final String id;
  final String title;
  final String description;
  final int discountPercent;
  final String ctaLabel;
  final String image;
  final bool isActive;
  final int displayOrder;

  const OfferEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.discountPercent,
    required this.ctaLabel,
    required this.image,
    required this.isActive,
    required this.displayOrder,
  });
}
