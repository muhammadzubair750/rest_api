import 'package:flutter/material.dart';
import 'package:rest_api/screens/post_result_screen.dart';

import '../api/apis.dart';
import '../model/post_model.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  late PostModel postModel;

  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final thumbnailCtrl = TextEditingController();
  final brandCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();

  bool loader = false;

  void submitProduct() async {
    if (titleCtrl.text.isEmpty ||
        priceCtrl.text.isEmpty ||
        descCtrl.text.isEmpty ||
        thumbnailCtrl.text.isEmpty ||
        brandCtrl.text.isEmpty ||
        categoryCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Required fields missing")),
      );
      return;
    }

    setState(() => loader = true);

    try {
      postModel = await MyApis.instance.postProduct(
        titleCtrl.text,
        descCtrl.text,
        int.tryParse(priceCtrl.text) ?? 0,
        thumbnailCtrl.text,
        brandCtrl.text,
        categoryCtrl.text,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PostResultScreen(product: postModel),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Product post nahi hua 😕")),
      );
    }

    setState(() => loader = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            field(titleCtrl, "Title"),
            field(descCtrl, "Description"),
            field(priceCtrl, "Price", isNumber: true),
            field(brandCtrl, "Brand"),
            field(categoryCtrl, "Category"),
            field(thumbnailCtrl, "Image URL"),

            const SizedBox(height: 20),

            loader
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: submitProduct,
              child: const Text("POST PRODUCT"),
            ),
          ],
        ),
      ),
    );
  }

  Widget field(TextEditingController c, String label,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
