import 'package:btlt2/views/menu.dart';
import 'package:flutter/material.dart';

//gọi menu ở đây để làm menu chọn bài
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MenuScreen(title: 'Menu Chọn Bài'),
    );
  }
}
