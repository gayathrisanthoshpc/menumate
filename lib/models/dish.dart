class Dish {
  final String name;
  final String description;
  final String price;
  final bool isVeg;

  Dish({
    required this.name,
    required this.description,
    required this.price,
    this.isVeg = true,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price']?.toString() ?? '',
      isVeg: json['isVeg'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'isVeg': isVeg,
    };
  }
}