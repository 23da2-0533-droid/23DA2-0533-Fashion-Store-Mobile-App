class Product {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String imageUrl;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    this.colors = const ['#000000', '#FFFFFF', '#8B4513'],
    this.description = 'A timeless piece crafted with meticulously sourced materials, designed for the modern individual who values both style and substance.',
  });
}
