class Product {
  const Product({
    required this.id,
    required this.title,
    required this.image,
    required this.category,
    required this.description,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: (json['id'] as num).toInt(),
        title: (json['title'] ?? '').toString(),
        image: (json['image'] ?? '').toString(),
        category: (json['category'] ?? '').toString(),
        description: (json['description'] ?? '').toString(),
        price: (json['price'] as num).toDouble(),
      );

  final int id;
  final String title;
  final String image;
  final String category;
  final String description;
  final double price;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'image': image,
        'category': category,
        'description': description,
        'price': price,
      };
}
