import '../domain/product.dart';
import '../domain/product_variant.dart';

class ProductRepository {
  Future<Product> getProduct() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return Product(
      id: "1",
      name: "T-Shirt",
      colors: ["Red", "Blue"],
      sizes: ["S", "M"],
      variants: [
        ProductVariant(
          id: "V1",
          color: "Red",
          size: "S",
          price: 499,
          stock: 10,
          image: "https://m.media-amazon.com/images/I/51+r14yGZvL.jpg",
        ),
        ProductVariant(
          id: "V2",
          color: "Red",
          size: "M",
          price: 549,
          stock: 0,
          image: "https://m.media-amazon.com/images/I/619rjmsu7IL._SY879_.jpg",
        ),
        ProductVariant(
          id: "V3",
          color: "Blue",
          size: "S",
          price: 520,
          stock: 6,
          image: "https://m.media-amazon.com/images/I/615J1D0P+9L._SY879_.jpg",
        ),
      ],
    );
  }
}