



import 'package:flutter/material.dart';
import 'package:rest_api/model/category_model.dart';

class CategoryDetailScreen extends StatefulWidget {
  final Product product;
  const CategoryDetailScreen({
    super.key, required this.product,
  });
  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}
class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('')),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: (){},
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(14),
          ),
          child: const Text("Add to Cart"),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(widget.product.images!.first, height: 250, fit: BoxFit.cover),
          const SizedBox(height: 16),
          Text(
            widget.product.title.toString(),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.product.description.toString(),
            style: const TextStyle(
              fontSize: 20,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '\$${widget.product.price.toString()}',
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
