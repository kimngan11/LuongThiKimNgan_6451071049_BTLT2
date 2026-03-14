import 'package:flutter/material.dart';

class Bai3NewsFeed extends StatefulWidget {
  const Bai3NewsFeed({super.key, required this.title});

  final String title;

  @override
  State<Bai3NewsFeed> createState() => _Bai3NewsFeedState();
}

class   _Bai3NewsFeedState extends State<Bai3NewsFeed> {
  final List<Map<String, String>> newsItems = [
    {
      'title': 'Bài báo 1',
      'description': 'TpHCM: Nhiều tuyến đường ùn tắc do mưa lớn',
      'image': 'assets/new1.jpg',
    },
    {
      'title': 'Bài báo 2',
      'description': 'Công nghệ mới thay đổi cách chúng ta làm việc',
      'image': 'assets/new2.jpeg',
    }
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
              child: ListView.builder(
                itemCount: newsItems.length,
                itemBuilder: (context, index) {
                  final news = newsItems[index];
                  return Card(
                    margin: const EdgeInsets.all(8.0),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            news['image']!,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            news['title']!,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            news['description']!,
                            style: const TextStyle(fontSize: 16),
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