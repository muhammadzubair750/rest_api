import 'package:flutter/material.dart';
import 'package:rest_api/api/apis.dart';
import 'package:rest_api/controller/favorite_controller.dart';
import 'package:rest_api/model/all_product_model.dart';
import 'package:rest_api/screens/cart_screen.dart';
import 'package:rest_api/screens/favorite_screen.dart';
import 'package:rest_api/screens/product_details_screen.dart';
import 'package:rest_api/screens/profile_screen.dart';
import 'package:rest_api/screens/search_screen.dart';
import '../model/update_product_screen.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool loader = true;

  AllProductsModel? allProductsModel;
  List<Product> originalProducts = [];

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  void getProducts() async {
    allProductsModel = await MyApis.instance.getAllProducts();
    if (allProductsModel?.products != null) {
      originalProducts = allProductsModel!.products!;
    }
    loader = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("ShopEasy"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoriteScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
            },
          ),
        ],
      ),
      body: loader
          ? const Center(child: CircularProgressIndicator())
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            readOnly: true,
            decoration: const InputDecoration(
              hintText: "Search product...",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
            },
          ),
          const SizedBox(height: 20),
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              image: const DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1606813907291-d86efa9b94db",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "All Products",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: originalProducts.length,
            itemBuilder: (context, index) {
              final item = originalProducts[index];

              return Card(
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ProductDetailScreen(mp: item)),
                          );
                        },
                        child: ProductCard(
                          image: (item.images != null && item.images!.isNotEmpty)
                              ? item.images!.first
                              : item.thumbnail ?? 'https://via.placeholder.com/150',
                          name: item.title ?? 'No title',
                          description: item.description ?? 'No description',
                          price: item.price?.toString() ?? '0',
                          icon: FavoriteController.instance.isFavorite(item)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          onTap: () {
                            setState(() {
                              FavoriteController.instance.toggleFavorite(item);
                            });
                          },
                          onEdit: () async {
                            final updatedProduct = await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => EditProductScreen(product: item)),
                            );
                            if (updatedProduct != null) {
                              setState(() {
                                originalProducts[index] = updatedProduct;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
