import 'package:flutter/material.dart';
import '../data/product_repository.dart';
import '../domain/product.dart';
import '../domain/product_variant.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository repository = ProductRepository();

  Product? product;

  String selectedColor = "Red";
  String selectedSize = "S";

  ProductVariant? get selectedVariant {
    if (product == null) return null;

    try {
      return product!.variants.firstWhere(
            (v) => v.color == selectedColor && v.size == selectedSize,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> loadProduct() async {
    product = await repository.getProduct();
    notifyListeners();
  }

  void selectColor(String color) {
    final exists = product!.variants.any(
          (v) => v.color == color && v.size == selectedSize,
    );

    if (exists) {
      selectedColor = color;
    } else {
      final fallback = product!.variants.firstWhere(
            (v) => v.color == color && v.isInStock,
        orElse: () => product!.variants.firstWhere((v) => v.color == color),
      );
      selectedColor = color;
      selectedSize = fallback.size;
    }

    notifyListeners();
  }

  void selectSize(String size) {
    final exists = product!.variants.any(
          (v) => v.size == size && v.color == selectedColor,
    );

    if (exists) {
      selectedSize = size;
    } else {
      final fallback =
      product!.variants.firstWhere((v) => v.size == size);
      selectedSize = size;
      selectedColor = fallback.color;
    }

    notifyListeners();
  }

  bool isSizeAvailable(String size) {
    return product!.variants.any(
          (v) => v.color == selectedColor && v.size == size,
    );
  }

  bool isColorAvailable(String color) {
    return product!.variants.any(
          (v) => v.size == selectedSize && v.color == color,
    );
  }
}