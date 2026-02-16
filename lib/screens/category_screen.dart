import 'package:flutter/material.dart';
import 'package:rest_api/api/apis.dart';
import 'package:rest_api/model/category_model.dart';
import 'package:rest_api/screens/catagery_details_screen.dart';
import '../widgets/product_card.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  bool loader = true;
  late CategoryModel categoryModel;

  String categoryNames = 'smartphones';

  List<String> categoryList = [
    "smartphones",
    "laptops",
    "home-decoration",
    "furniture",
    "tops",
    "mens-shoes",
  ];

  void getCategory() async {
    categoryModel = await MyApis.instance.getCategorydata(categoryNames);
    setState(() {
      loader = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Categories"), centerTitle: true),
      body: loader
          ? Center(child: CircularProgressIndicator())
          : Column(
            children: [
              Container(
        height: 50,
        color: Colors.white,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          scrollDirection: Axis.horizontal,
          itemCount: categoryList.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (context, index) {
            final isSelected = categoryNames == categoryList[index];

            return InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() {
                  loader = true;
                  categoryNames = categoryList[index];
                });
                getCategory();
              },
              child: Container(
                width: 110,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  categoryList[index],
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            );
          },
        ),
      ),
        // 🔥 RIGHT PRODUCTS LIST
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: categoryModel.products?.length ?? 0,
                  itemBuilder: (context, index) {
                    final product = categoryModel.products?[index];
                    if (product == null) return SizedBox();
                    return ProductCard(
                      image: product.images!.first,
                      name: product.title.toString(),
                      description: product.description.toString(),
                      price: product.price.toString(),
                      icon: Icons.delete_forever_sharp,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CategoryDetailScreen(product: product),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
    );
  }
}
