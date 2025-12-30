// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../Data/model/FloorItemModel/floor-item-model.dart';
// import '../../Utils/Const/color_const.dart';

// class HomeController extends GetxController {

//   final floorItems = <FloorItem>[].obs;
//   final isDesignMode = true.obs;
//   final selectedItem = Rxn<FloorItem>();
//   int itemCounter = 0;

//   final List<Map<String, dynamic>> furnitureTemplates = [
//     {
//       'type': 'table',
//       'label': 'Table (4)',
//       'icon': Icons.table_bar,
//       'shape': 'square',
//       'capacity': 4,
//       'color': primary,
//       'size': 70.0,
//     },
//     {
//       'type': 'table',
//       'label': 'Table (2)',
//       'icon': Icons.table_restaurant,
//       'shape': 'round',
//       'capacity': 2,
//       'color': primary,
//       'size': 60.0,
//     },
//     {
//       'type': 'table',
//       'label': 'Long Table',
//       'icon': Icons.table_chart,
//       'shape': 'rectangle',
//       'capacity': 6,
//       'color': primary,
//       'size': 90.0,
//     },
//     {
//       'type': 'chair',
//       'label': 'Chair',
//       'icon': Icons.chair,
//       'shape': 'square',
//       'capacity': 1,
//       'color': primary,
//       'size': 40.0,
//     },
  
//   ];

//   void toggleMode() {
//     isDesignMode.value = !isDesignMode.value;
//     selectedItem.value = null;
//   }

//   void clearAll() {
//     floorItems.clear();
//     selectedItem.value = null;
//   }

//   void addItem(Map<String, dynamic> template, Offset position) {
//     itemCounter++;
//     floorItems.add(
//       FloorItem(
//         id: '${template['type']}_$itemCounter',
//         type: template['type'],
//         position: position,
//         shape: template['shape'],
//         capacity: template['capacity'],
//         color: template['color'],
//         size: template['size'],
//       ),
//     );
//   }

//   void selectItem(FloorItem item) {
//     if (isDesignMode.value) {
//       selectedItem.value = item;
//     }
//   }

//   void updateItemPosition(FloorItem item, Offset newPosition) {
//     item.position = newPosition;
//     floorItems.refresh();
//   }

//   void deleteItem(FloorItem item) {
//     floorItems.remove(item);
//     selectedItem.value = null;
//   }

//   void copyItem(FloorItem item) {
//     itemCounter++;
//     floorItems.add(
//       FloorItem(
//         id: '${item.type}_$itemCounter',
//         type: item.type,
//         position: Offset(item.position.dx + 20, item.position.dy + 20),
//         shape: item.shape,
//         capacity: item.capacity,
//         color: item.color,
//         size: item.size,
//       ),
//     );
//   }

//   String exportToJson() {
//     return json.encode({
//       'restaurant': 'Floor Plan',
//       'items': floorItems.map((e) => e.toJson()).toList(),
//     });
//   }

//   IconData getIconForType(String type) {
//     switch (type) {
//       case 'table':
//         return Icons.table_bar;
//      default:
//         return Icons.chair;

  
//     }
//   }
// }


import 'dart:convert';
import 'dart:ui';
import 'package:get/get.dart';

import '../../Data/model/TableModel/table_model.dart';
import '../../Data/model/TableModel/zone_model.dart';

class HomeController extends GetxController {
  final zones = <ZoneModel>[].obs;
  final selectedZoneIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadJson();
  }

  void loadJson() {
    final data = jsonDecode(mockJson);
    final zoneList = data['restaurant']['floorPlan']['zones'] as List;
    zones.value = zoneList.map((e) => ZoneModel.fromJson(e)).toList();
  }

  ZoneModel get selectedZone => zones[selectedZoneIndex.value];

  void updateTablePosition(TableModel table, Offset delta) {
    table.x += delta.dx;
    table.y += delta.dy;
    zones.refresh();
  }
}

class HexColor extends Color {
  HexColor(String hex) : super(int.parse(hex.replaceFirst('#', '0xff')));
}


const String mockJson = '''
{
  "restaurant": {
    "floorPlan": {
      "zones": [
        {
          "zoneId": "zone_1",
          "name": "Main Dining",
          "color": "#E3F2FD",
          "tables": [
            {
              "tableId": "T1",
              "label": "Table 1",
              "type": "round",
              "status": "available",
              "position": { "x": 50, "y": 150 },
              "size": { "radius": 40 },
              "capacity": 4,
              "meta": { "draggable": true },
              "seats": [
                { "seatId": "T1_S1", "angle": 0, "status": "empty" },
                { "seatId": "T1_S2", "angle": 90, "status": "empty" },
                { "seatId": "T1_S3", "angle": 180, "status": "empty" },
                { "seatId": "T1_S4", "angle": 270, "status": "empty" }
              ]
            },
            {
              "tableId": "T2",
              "label": "Table 2",
              "type": "rectangle",
              "status": "occupied",
              "position": { "x": 200, "y": 150 },
              "size": { "width": 120, "height": 60 },
              "capacity": 6,
              "meta": { "draggable": true },
              "seats": [
                { "seatId": "T2_S1", "position": { "x": 0, "y": -30 }, "status": "occupied" },
                { "seatId": "T2_S2", "position": { "x": 40, "y": -30 }, "status": "occupied" },
                { "seatId": "T2_S3", "position": { "x": -40, "y": -30 }, "status": "empty" },
                { "seatId": "T2_S4", "position": { "x": 0, "y": 30 }, "status": "empty" }
              ]
            }
          ]
        }
      ]
    }
  }
}
''';