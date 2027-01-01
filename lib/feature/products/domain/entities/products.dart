class ProductEntity {
  final String? id;
  final String? title;
  final String? description;
  final double price;
  final String? image;
  const ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    Object? category,
    Object? images,
  });
}
