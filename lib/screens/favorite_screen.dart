import 'package:flutter/material.dart';

import '../controller/favorite_controller.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final fav = FavoriteController.instance;

  @override
  Widget build(BuildContext context) {
    final favorites = fav.favoriteItems;

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index].product;

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                item.images!.first,
                width: 100,
                fit: BoxFit.cover,
              ),
              title: Text(item.title.toString(),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
              subtitle: Text(item.description.toString(),maxLines: 2,),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    fav.removeFavorite(item);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
