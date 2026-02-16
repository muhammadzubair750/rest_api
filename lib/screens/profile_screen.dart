

import 'package:flutter/material.dart';
import '../widgets/profile_tile.dart';
import 'add_product_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔵 Profile Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150",
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Muhammad Zubair",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "zubair@email.com",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 🔹 Account Section
          const Text(
            "Account",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const ProfileTile(
                  icon: Icons.person,
                  title: "Edit Profile",
                ),
                const Divider(height: 1),
                const ProfileTile(
                  icon: Icons.location_on,
                  title: "Shipping Address",
                ),
                InkWell(
                  child: const ProfileTile(
                    icon: Icons.add,
                    title: "Post Product",
                  ),
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddProductScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                const ProfileTile(
                  icon: Icons.payment,
                  title: "Payment Methods",
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 🔹 App Section
          const Text(
            "App",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: const [
                ProfileTile(
                  icon: Icons.notifications,
                  title: "Notifications",
                ),
                Divider(height: 1),
                ProfileTile(
                  icon: Icons.help_outline,
                  title: "Help & Support",
                ),
                Divider(height: 1),
                ProfileTile(
                  icon: Icons.logout,
                  title: "Logout",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
