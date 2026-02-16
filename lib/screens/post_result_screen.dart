import 'package:flutter/material.dart';

import '../model/post_model.dart';

class PostResultScreen extends StatelessWidget {
  final PostModel product;

  const PostResultScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Added")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// IMAGE
            if (product.thumbnail != null && product.thumbnail!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  product.thumbnail ?? "",
                  height: 200,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.image_not_supported, size: 100),
                ),
              ),

            const SizedBox(height: 16),

            /// TITLE
            Text(
              product.title ?? "No Title",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            /// PRICE
            Text(
              "Price: \$${product.price ?? 0}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 6),

            /// BRAND & CATEGORY
            Text("Brand: ${product.brand ?? '-'}"),
            Text("Category: ${product.category ?? '-'}"),

            const SizedBox(height: 12),

            /// DESCRIPTION
            Text(
              product.description ?? "No Description",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
