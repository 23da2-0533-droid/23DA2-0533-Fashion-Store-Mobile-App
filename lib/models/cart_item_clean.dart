class CartItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String color;
  final String size;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.color,
    required this.size,
    this.quantity = 1,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      name: name,
      category: category,
      price: price,
      imageUrl: imageUrl,
      color: color,
      size: size,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'imageUrl': imageUrl,
      'color': color,
      'size': size,
      'quantity': quantity,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
      color: json['color'],
      size: json['size'],
      quantity: json['quantity'],
    );
  }

  String get uniqueKey => '${id}_${color}_${size}';

  double get totalPrice => price * quantity;
}
