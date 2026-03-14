import 'package:flutter/material.dart';

class Bai5ExpansionPanelList extends StatefulWidget {
  const Bai5ExpansionPanelList({super.key, required this.title});

  final String title;

  @override
  State<Bai5ExpansionPanelList> createState() => _Bai5ExpansionPanelListState();
}

class _Bai5ExpansionPanelListState extends State<Bai5ExpansionPanelList> {
  List<Item> items = [
    Item(header: "Fruits", body: ["🍎 Apple", "🍌 Banana", "🍊 Orange"]),
    Item(
      header: "Vegetables",
      body: ["🥕 Carrot", "🥦 Broccoli", "🥬 Spinach"],
    ),
    Item(header: "Drinks", body: ["💧 Water", "🧃 Juice", "🥤 Soda"]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.blue),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Lương Thị Kim Ngân - 6451071049",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            ExpansionPanelList(
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  items[index].isExpanded = !items[index].isExpanded;
                });
              },

              children: items.map((Item item) {
                int index = items.indexOf(item);

                return ExpansionPanel(
                  canTapOnHeader: true,

                  headerBuilder: (context, isExpanded) {
                    return ListTile(
                      title: Text(
                        item.header,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  },

                  body: Column(
                    children: item.body.map((e) {
                      return ListTile(title: Text(e));
                    }).toList(),
                  ),

                  isExpanded: items[index].isExpanded,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class Item {
  String header;
  List<String> body;
  bool isExpanded;

  Item({required this.header, required this.body, this.isExpanded = false});
}
