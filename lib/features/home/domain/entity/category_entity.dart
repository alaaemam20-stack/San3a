class CategoryEntity {
  final String id;
  final String name;
  final String icon;
  final bool isActive;
  final int displayOrder;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.icon,
    required this.isActive,
    required this.displayOrder,
  });
}
