import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Data/model/FloorItemModel/floor-item-model.dart';
import '../../Utils/Const/color_const.dart';

class HomeController extends GetxController {

  final floorItems = <FloorItem>[].obs;
  final isDesignMode = true.obs;
  final selectedItem = Rxn<FloorItem>();
  int itemCounter = 0;

  final List<Map<String, dynamic>> furnitureTemplates = [
    {
      'type': 'table',
      'label': 'Table (4)',
      'icon': Icons.table_bar,
      'shape': 'square',
      'capacity': 4,
      'color': primary,
      'size': 70.0,
    },
    {
      'type': 'table',
      'label': 'Table (2)',
      'icon': Icons.table_restaurant,
      'shape': 'round',
      'capacity': 2,
      'color': primary,
      'size': 60.0,
    },
    {
      'type': 'table',
      'label': 'Long Table',
      'icon': Icons.table_chart,
      'shape': 'rectangle',
      'capacity': 6,
      'color': primary,
      'size': 90.0,
    },
    {
      'type': 'chair',
      'label': 'Chair',
      'icon': Icons.chair,
      'shape': 'square',
      'capacity': 1,
      'color': primary,
      'size': 40.0,
    },
  
  ];

  void toggleMode() {
    isDesignMode.value = !isDesignMode.value;
    selectedItem.value = null;
  }

  void clearAll() {
    floorItems.clear();
    selectedItem.value = null;
  }

  void addItem(Map<String, dynamic> template, Offset position) {
    itemCounter++;
    floorItems.add(
      FloorItem(
        id: '${template['type']}_$itemCounter',
        type: template['type'],
        position: position,
        shape: template['shape'],
        capacity: template['capacity'],
        color: template['color'],
        size: template['size'],
      ),
    );
  }

  void selectItem(FloorItem item) {
    if (isDesignMode.value) {
      selectedItem.value = item;
    }
  }

  void updateItemPosition(FloorItem item, Offset newPosition) {
    item.position = newPosition;
    floorItems.refresh();
  }

  void deleteItem(FloorItem item) {
    floorItems.remove(item);
    selectedItem.value = null;
  }

  void copyItem(FloorItem item) {
    itemCounter++;
    floorItems.add(
      FloorItem(
        id: '${item.type}_$itemCounter',
        type: item.type,
        position: Offset(item.position.dx + 20, item.position.dy + 20),
        shape: item.shape,
        capacity: item.capacity,
        color: item.color,
        size: item.size,
      ),
    );
  }

  String exportToJson() {
    return json.encode({
      'restaurant': 'Floor Plan',
      'items': floorItems.map((e) => e.toJson()).toList(),
    });
  }

  IconData getIconForType(String type) {
    switch (type) {
      case 'table':
        return Icons.table_bar;
     default:
        return Icons.chair;

  
    }
  }
}
