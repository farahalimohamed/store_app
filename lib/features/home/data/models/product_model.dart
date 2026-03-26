class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int stock;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.stock,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    price: (json['price'] as num).toDouble(),
    imageUrl: json['thumbnail'] ?? '',
    rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    stock: json['stock'] ?? 0,
  );

  // Add toJson method
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'imageUrl': imageUrl,
    'rating': rating,
    'stock': stock,
  };
}