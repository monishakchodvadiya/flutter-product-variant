import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/product_provider.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    if (provider.product == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return _buildView(context, provider);
  }

  Widget _buildView(BuildContext context, ProductProvider provider) {
    final product = provider.product!;
    final variant = provider.selectedVariant!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        elevation: 0,
        title: Text(product.name),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _buildImage(variant),

            _buildProductInfo(product, variant),

            _buildColorSelector(provider),

            _buildSizeSelector(provider),

            const SizedBox(height: 100),
          ],
        ),
      ),

      bottomNavigationBar: _buildFooter(variant),
    );
  }

  Widget _buildImage(variant) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            color: Colors.black.withOpacity(0.1),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          variant.image,
          height: 260,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProductInfo(product, variant) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "₹${variant.price}",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                variant.isInStock
                    ? Icons.check_circle
                    : Icons.cancel,
                color: variant.isInStock
                    ? Colors.green
                    : Colors.red,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                variant.isInStock
                    ? "In Stock"
                    : "Out of Stock",
                style: TextStyle(
                  color: variant.isInStock
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorSelector(ProductProvider provider) {
    final product = provider.product!;

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Select Color",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            children: product.colors.map((color) {
              final selected = provider.selectedColor == color;
              final available = provider.isColorAvailable(color);

              Color circleColor =
              color == "Red" ? Colors.red : Colors.blue;

              return GestureDetector(
                onTap: available
                    ? () => provider.selectColor(color)
                    : null,
                child: Opacity(
                  opacity: available ? 1 : 0.3,
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: selected
                          ? Border.all(color: Colors.black, width: 2)
                          : null,
                    ),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: circleColor,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeSelector(ProductProvider provider) {
    final product = provider.product!;

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Select Size",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            children: product.sizes.map((size) {
              final selected = provider.selectedSize == size;
              final available = provider.isSizeAvailable(size);

              return GestureDetector(
                onTap: available
                    ? () => provider.selectSize(size)
                    : null,
                child: Opacity(
                  opacity: available ? 1 : 0.3,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:
                      selected ? Colors.black : Colors.white,
                      border:
                      Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      size,
                      style: TextStyle(
                        color: selected
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(variant) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black12,
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "₹${variant.price}",
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ElevatedButton(
              onPressed:
              variant.isInStock ? () {} : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding:
                const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                variant.isInStock
                    ? "Add to Cart"
                    : "Out of Stock",
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      margin:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }
}