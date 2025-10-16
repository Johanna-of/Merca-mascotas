class Product {
  final String id;
  final String name;
  final double price;
  final String description;
  final String medidas;
  final String incluye;
  final String materiales;
  final String color;
  final List<String> imagePaths; 
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.medidas,
    required this.incluye,
    required this.materiales,
    required this.color,
    required this.imagePaths,
    required this.category,
  });
}