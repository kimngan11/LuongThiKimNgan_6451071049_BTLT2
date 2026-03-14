import 'package:flutter/material.dart';

class Bai4ProductList extends StatefulWidget {
  const Bai4ProductList({super.key, required this.title});

  final String title;

  @override
  State<Bai4ProductList> createState() => _Bai4ProductListState();
}

class _Bai4ProductListState extends State<Bai4ProductList> {
  final List<Map<String, String>> products = [
    {'name': 'Product 1', 'price': '\$20', 'image': 'assets/ao1.jpg'},
    {'name': 'Product 2', 'price': '\$30', 'image': 'assets/ao2.jpg'},
    {'name': 'Product 3', 'price': '\$25', 'image': 'assets/ao3.jpg'},
    {'name': 'Product 4', 'price': '\$15', 'image': 'assets/ao4.jpg'},
    {'name': 'Product 5', 'price': '\$40', 'image': 'assets/ao5.jpg'},
    {'name': 'Product 6', 'price': '\$35', 'image': 'assets/ao7.webp'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Lương Thị Kim Ngân - MSSV: 6451071049",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.all(8.0),
                childAspectRatio: 0.75,
                children: products.map((product) {
                  return GridTile(
                    child: Column(
                      children: [
                        Image.asset(
                          product['image']!,
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product['name']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product['price']!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
