class Product {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String imagePath;
  final String category;
  final String description;
  final Map<String, String> specifications;
  final List<String> colors;

  // Selected options (e.g. user color choice in cart)
  final String? selectedColor;

  Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imagePath,
    required this.category,
    required this.description,
    required this.specifications,
    required this.colors,
    this.selectedColor,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String,
      price: (json['price'] as num).toDouble(),
      imagePath: json['imagePath'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      specifications: Map<String, String>.from(json['specifications'] as Map),
      colors: List<String>.from(json['colors'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'price': price,
      'imagePath': imagePath,
      'category': category,
      'description': description,
      'specifications': specifications,
      'colors': colors,
      if (selectedColor != null) 'selectedColor': selectedColor,
    };
  }

  Product copyWith({
    String? id,
    String? name,
    String? subtitle,
    double? price,
    String? imagePath,
    String? category,
    String? description,
    Map<String, String>? specifications,
    List<String>? colors,
    String? selectedColor,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      price: price ?? this.price,
      imagePath: imagePath ?? this.imagePath,
      category: category ?? this.category,
      description: description ?? this.description,
      specifications: specifications ?? this.specifications,
      colors: colors ?? this.colors,
      selectedColor: selectedColor ?? this.selectedColor,
    );
  }
}
