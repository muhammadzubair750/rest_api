import 'package:flutter/material.dart';
import '../api/apis.dart';
import '../model/all_product_model.dart';

class EditProductScreen extends StatefulWidget {
  final Product product;
  const EditProductScreen({super.key, required this.product});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  late TextEditingController titleCtrl;
  late TextEditingController priceCtrl;
  late TextEditingController descCtrl;
  late TextEditingController imageCtrl;

  bool loader = false;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.product.title);
    priceCtrl = TextEditingController(text: widget.product.price.toString());
    descCtrl = TextEditingController(text: widget.product.description);
    imageCtrl = TextEditingController(text: widget.product.thumbnail);
  }

  void update() async {
    setState(() => loader = true);

    Product? updated = await MyApis.instance.updateProduct(
      id: widget.product.id!,
      title: titleCtrl.text.trim(),
      price: double.parse(priceCtrl.text.trim()),
      description: descCtrl.text.trim(),
      thumbnail: imageCtrl.text.trim(),
    );

    setState(() => loader = false);

    if (updated != null) {
      final mergedProduct = widget.product.copyWith(
        title: updated.title,
        price: updated.price,
        description: updated.description,
        thumbnail: updated.thumbnail,
      );

      Navigator.pop(context, mergedProduct);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Title")),
              const SizedBox(height: 12),
              TextField(
                controller: priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Price"),
              ),
              const SizedBox(height: 12),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: "Description")),
              const SizedBox(height: 12),
              TextField(controller: imageCtrl, decoration: const InputDecoration(labelText: "Image URL")),
              const SizedBox(height: 24),
              loader
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: update,
                child: const Text("UPDATE"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
