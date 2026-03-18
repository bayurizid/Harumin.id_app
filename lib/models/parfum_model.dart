class Parfum {
  final String name;
  final String brand;
  final int price;
  final int stock;
  final String image;
  final String description;

  const Parfum({
    required this.name,
    required this.brand,
    required this.price,
    required this.stock,
    required this.image,
    required this.description,
  });

  /// OPTIONAL (BONUS BIAR LEBIH POWERFUL)
  bool get isAvailable => stock > 0;
}