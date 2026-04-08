import 'product_variant.dart';

class Product {
  final String id;
  final String name;
  final List<ProductVariant> variants;
  final List<String> colors;
  final List<String> sizes;

  Product({
    required this.id,
    required this.name,
    required this.variants,
    required this.colors,
    required this.sizes,
  });
}