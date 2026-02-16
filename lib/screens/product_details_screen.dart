import 'package:flutter/material.dart';
import 'package:rest_api/model/all_product_model.dart';
import '../controller/cart_controller.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product mp;
  const ProductDetailScreen({super.key, required this.mp});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.mp.title ?? "")),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: () {
            CartController.instance.addToCart(widget.mp);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Product added to cart")),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(14),
          ),
          child: const Text("Add to Cart"),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(widget.mp.images!.first, height: 250, fit: BoxFit.cover),
          const SizedBox(height: 16),
          Text(
            widget.mp.title ?? "",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            widget.mp.description ?? "",
            style: const TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            '\$${widget.mp.price}',
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
