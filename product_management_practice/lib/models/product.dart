class Product {
  late int id;
  late String name;
  String? description;
  late double price;
  String? imageUrl;
  String? sku;
  late bool isFavorite;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.imageUrl,
    this.sku,
    this.isFavorite = false
  });

  Product.withoutId({
    this.id = 0,
    required this.name,
    this.description,
    required this.price,
    this.imageUrl,
    this.sku,
    this.isFavorite = false
  });
}
