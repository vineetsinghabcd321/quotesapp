import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quotesapp/models/selection.dart';

class RandomScreen extends StatelessWidget {
  const RandomScreen({super.key});

  static final List<Selection> items = <Selection>[
    Selection(name: "Vinet", college: "GCET", isSelected: false),
    Selection(name: "Vinet", college: "GCET", isSelected: false),
    Selection(name: "Vinet", college: "GCET", isSelected: false),
    Selection(name: "Vinet", college: "GCET", isSelected: false),
    Selection(name: "Vinet", college: "GCET", isSelected: false),
  ];

  static final RxSet<int> selectedIndexes = <int>{}.obs;

  void _toggleSelection(int index) {
    if (selectedIndexes.contains(index)) {
      selectedIndexes.remove(index);
    } else {
      selectedIndexes.add(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          return Obx(() {
            final bool isSelected = selectedIndexes.contains(index);

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                color: isSelected ? Colors.blue : Colors.green,
                child: ListTile(
                  onTap: () => _toggleSelection(index),
                  title: Text(items[index].name),
                  subtitle: Text(items[index].college),
                ),
              ),
            );
          });
        },
      ),
    );
  }
}
