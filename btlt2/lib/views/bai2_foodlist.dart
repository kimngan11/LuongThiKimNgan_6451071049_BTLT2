import 'package:flutter/material.dart';

class Bai2FoodList extends StatefulWidget {
  const Bai2FoodList({super.key, required this.title, required TextAlign textalign});

  final String title;

  @override
  State<Bai2FoodList> createState() => _Bai2FoodListState();
}

class _Bai2FoodListState extends State<Bai2FoodList> {
  final List<Map<String, String>> foodItems = [
    {
      'name': 'Pizza',
      'description': 'Delicious pizza ',
      'price': '\$10',
      'image': 'assets/pizza.avif',
    },
    {
      'name': 'Burger',
      'description': 'Juicy burger with fresh ingredients',
      'price': '\$8',
      'image': 'assets/burger.jpg',
    },
    {
      'name': 'Pasta',
      'description': 'Creamy pasta with rich sauce',
      'price': '\$12',
      'image': 'assets/pasta.webp',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      // thêm tên ở trên cùng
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
            const Text(
              "Danh Sách Món Ăn",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: foodItems.length,
                itemBuilder: (context, index) {
                  final food = foodItems[index];
                  return Card(
                    margin: const EdgeInsets.all(8.0),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage(food['image']!),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                food['name']!,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                food['description']!,
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                food['price']!,
                                style: const TextStyle(fontSize: 16, color: Colors.blueAccent),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}