// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../models/shirt_model.dart';
import 'insert_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ShirtType? _selectedType;

  Widget _buildCategoryMenu() {
    final List<ShirtType?> categories = [null, ...ShirtType.values];
    return Container(
      height: 60,
      color: Theme.of(context).appBarTheme.backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final bool isSelected = category == _selectedType;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ChoiceChip(
              label: Text(category == null ? "ทั้งหมด" : getEnumDisplayName(category)),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedType = category;
                });
              },
              selectedColor: Colors.white,
              backgroundColor: Colors.orange.shade100.withOpacity(0.5),
              labelStyle: TextStyle(
                color: isSelected ? Colors.orange.shade800 : Colors.black54,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Shirt> filteredShirts;
    if (_selectedType == null) {
      filteredShirts = availableShirts;
    } else {
      filteredShirts = availableShirts.where((shirt) => shirt.type == _selectedType).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(" "),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20.0),
            child: Center(
              child: Text(
                "CET STORE 184",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCategoryMenu(),
          // ✅ แก้ไขโดยการเพิ่ม Expanded ครอบ GridView
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.7,
              ),
              itemCount: filteredShirts.length,
              itemBuilder: (context, index) {
                final shirt = filteredShirts[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(shirt: shirt),
                      ),
                    );
                  },
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            color: Colors.black12,
                            width: double.infinity,
                            child: Image.asset(
                              shirt.imagePathFront,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.error, size: 40);
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                getEnumDisplayName(shirt.brand),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                getEnumDisplayName(shirt.type),
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                              Text(
                                "฿${shirt.price.toStringAsFixed(2)}",
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const InsertScreen()),
          ).then((_) {
            setState(() {});
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}