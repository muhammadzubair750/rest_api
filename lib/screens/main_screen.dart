

import 'package:flutter/material.dart';
import 'package:rest_api/screens/cart_screen.dart';
import 'package:rest_api/screens/home_screen.dart';
import 'package:rest_api/screens/profile_screen.dart';
import 'category_screen.dart';
import 'favorite_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  List<Widget> screens= [
    const HomeScreen(),
    const FavoriteScreen(),
    const CartScreen(),
    const CategoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.red,
          unselectedItemColor:Colors.black,
          showUnselectedLabels: true,
          onTap: (index){
          setState(() {
            currentIndex = index;
          });
          },

          items: [
        BottomNavigationBarItem(icon: const Icon(Icons.home),label: 'Home',
        activeIcon: Icon(Icons.home)
        ),
        BottomNavigationBarItem(icon: const Icon(Icons.favorite_border), label: 'Favorite',
        activeIcon: Icon(Icons.favorite)
        ),
        BottomNavigationBarItem(icon: const Icon(Icons.add_shopping_cart),label: 'Cart',
        activeIcon: Icon(Icons.shopping_cart)
        ),
        BottomNavigationBarItem(icon: const Icon(Icons.category_outlined),label: 'Category',
        activeIcon: Icon(Icons.category)
        ),
      ]),
    );
  }
}
