import 'package:btlt2/views/bai1_profile.dart';
import 'package:btlt2/views/bai2_foodlist.dart';
import 'package:btlt2/views/bai3_newsfeed.dart';
import 'package:btlt2/views/bai4_productList.dart';
import 'package:btlt2/views/bai5_ExpansionPanelList.dart';
import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),

      body: ListView(
        children: [
          const SizedBox(height: 20),

          const Center(
            child: Text(
              "Lương Thị Kim Ngân - MSSV: 6451071049",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 20),

          ListTile(
            title: const Text('Bài 1: Profile'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Bai1Profile(title: 'Profile'),
                ),
              );
            },
          ),

          ListTile(
            title: const Text('Bài 2: Danh Sách Món Ăn'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const Bai2FoodList(title: 'Danh Sách Món Ăn', textalign: TextAlign.center),
                ),
              );
            },
          ),

          ListTile(
            title: const Text('Bài 3: News Feed'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Bai3NewsFeed(title: 'News Feed'),
                ),
              );
            },
          ),

          ListTile(
            title: const Text('Bài 4: Product List'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const Bai4ProductList(title: 'Product List'),
                ),
              );
            },
          ),

          ListTile(
            title: const Text('Bài 5: Expansion Panel List'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Bai5ExpansionPanelList(
                    title: 'Expansion Panel List',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
