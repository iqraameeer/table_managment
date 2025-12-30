// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';

// import '../../Utils/Const/color_const.dart';
// import '../../Utils/Extensions/text_extension.dart';
// import '../../Utils/Extensions/Helper/grid_painter.dart';
// import '../../Data/model/FloorItemModel/floor-item-model.dart';
// import 'home_view_controller.dart';

// class HomeScreen extends StatelessWidget {
//   HomeScreen({Key? key}) : super(key: key);

//   final HomeController controller = Get.put(HomeController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: primary,
//         title: Obx(
//           () => Text(
//             controller.isDesignMode.value ? 'Design Mode' : 'Preview Mode',
//             style: context.titleLarge!.copyWith(color: textColor),
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: Obx(
//               () => Icon(
//                 controller.isDesignMode.value
//                     ? Icons.preview
//                     : Icons.edit,
//               ),
//             ),
//             onPressed: controller.toggleMode,
//           ),
//           IconButton(
//             icon: Icon(Icons.delete, color: textColor),
//             onPressed: controller.clearAll,
//           ),
//           IconButton(
//             icon: Icon(Icons.download, color: textColor),
//             onPressed: () {
//               final jsonData = controller.exportToJson();
//               Get.dialog(
//                 AlertDialog(
//                   title: Text('Export JSON', style: context.bodyLarge),
//                   content: SingleChildScrollView(
//                     child: SelectableText(jsonData),
//                   ),
//                   actions: [
//                     TextButton(
//                       onPressed: Get.back,
//                       child: Text('Close', style: context.bodyLarge),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Obx(
//             () => controller.isDesignMode.value
//                 ? furnitureToolbar()
//                 : const SizedBox(),
//           ),
//           Expanded(child: canvas()),
//           Obx(
//             () => controller.selectedItem.value != null &&
//                     controller.isDesignMode.value
//                 ? itemControls()
//                 : const SizedBox(),
//           ),
//         ],
//       ),
//     );
//   }


//   Widget furnitureToolbar() {
//     return Container(
//       height: 100.h,
//       color: grey.withOpacity(0.5),
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:  EdgeInsets.all(8.h),
//         itemCount: controller.furnitureTemplates.length,
//         itemBuilder: (context, index) {
//           final template = controller.furnitureTemplates[index];
//           return Padding(
//             padding:  EdgeInsets.symmetric(horizontal: 4.w),
//             child: Draggable<Map<String, dynamic>>(
//               data: template,
//               feedback: Material(
//                 elevation: 8,
//                 borderRadius: BorderRadius.circular(8.r),
//                 child: Container(
//                   width: template['size'],
//                   height: template['size'],
//                   decoration: BoxDecoration(
//                     color:
//                         (template['color'] as Color).withOpacity(0.8),
//                     borderRadius: BorderRadius.circular(8.r),
//                   ),
//                   child: Center(
//                     child: Icon(
//                       template['icon'],
//                       color: white,
//                       size: 32.sp,
//                     ),
//                   ),
//                 ),
//               ),
//               childWhenDragging:
//                   furnitureButton(template, opacity: 0.5),
//               child: furnitureButton(template),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget furnitureButton(Map<String, dynamic> template,
//       {double opacity = 1.0}) {
//     return Opacity(
//       opacity: opacity,
//       child: Container(
//         width: 80.w,
//         decoration: BoxDecoration(
//           color: white,
//           borderRadius: BorderRadius.circular(8.r),
//           border: Border.all(color: grey.withOpacity(0.5)!),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               template['icon'],
//               size: 36.sp,
//               color: template['color'],
//             ),
//           5.verticalSpace,
//             Text(
//               template['label'],
//               style:  TextStyle(fontSize: 11),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }


//   Widget canvas() {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return DragTarget<Map<String, dynamic>>(
//           onWillAccept: (_) => controller.isDesignMode.value,
//           onAcceptWithDetails: (details) {
//             final box = context.findRenderObject() as RenderBox;
//             final localPosition =
//                 box.globalToLocal(details.offset);
//             controller.addItem(details.data, localPosition);
//           },
//           builder: (_, __, ___) {
//             return GestureDetector(
//               onTap: () => controller.selectedItem.value = null,
//               child: Container(
//                 width: constraints.maxWidth,
//                 height: constraints.maxHeight,
//                 color: grey.withOpacity(0.5),
//                 child: Stack(
//                   children: [
//                     CustomPaint(
//                       size: Size(constraints.maxWidth,
//                           constraints.maxHeight),
//                       painter: GridPainter(),
//                     ),
//                     Obx(
//                       () => Stack(
//                         children: controller.floorItems
//                             .map((item) =>
//                                 floorItem(item, constraints))
//                             .toList(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget floorItem(
//       FloorItem item, BoxConstraints constraints) {
//     final isSelected =
//         controller.selectedItem.value == item;

//     return Positioned(
//       left: item.position.dx - item.size / 2,
//       top: item.position.dy - item.size / 2,
//       child: GestureDetector(
//         onTap: () => controller.selectItem(item),
//         onPanUpdate: (details) {
//           if (!controller.isDesignMode.value) return;

//           final newX = (item.position.dx + details.delta.dx)
//               .clamp(item.size / 2,
//                   constraints.maxWidth - item.size / 2);
//           final newY = (item.position.dy + details.delta.dy)
//               .clamp(item.size / 2,
//                   constraints.maxHeight - item.size / 2);

//           controller.updateItemPosition(
//               item, Offset(newX, newY));
//         },
//         child: items(item, isSelected),
//       ),
//     );
//   }

//   Widget items(FloorItem item, bool isSelected) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 100),
//       width: item.size,
//       height: item.size,
//       decoration: BoxDecoration(
//         color: item.color.withOpacity(0.9),
//         shape: item.shape == 'round'
//             ? BoxShape.circle
//             : BoxShape.rectangle,
//         borderRadius: item.shape == 'rectangle'
//             ? BorderRadius.circular(8.r)
//             : item.shape == 'square'
//                 ? BorderRadius.circular(4.r)
//                 : null,
//         border: Border.all(
//           color: isSelected ? primary : black,
//           width: isSelected ? 3 : 1,
//         ),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               controller.getIconForType(item.type),
//               color:white,
//               size: item.size * 0.4,
//             ),
//             if (item.capacity != null)
//               Text(
//                 '${item.capacity}p',
//                 style: TextStyle(
//                   color: white,
//                   fontSize: item.size * 0.15,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }


//   Widget itemControls() {
//     final item = controller.selectedItem.value!;
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 8,
//               offset: const Offset(0, -2)),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('Edit: ${item.id}',
//                   style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold)),
//               IconButton(
//                 icon: const Icon(Icons.close),
//                 onPressed: () =>
//                     controller.selectedItem.value = null,
//               ),
//             ],
//           ),
//           Slider(
//             value: item.size,
//             min: 40,
//             max: 150,
//             onChanged: (v) {
//               item.size = v;
//               controller.floorItems.refresh();
//             },
//           ),
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton.icon(
//                   onPressed: () =>
//                       controller.copyItem(item),
//                   icon: const Icon(Icons.copy),
//                   label: const Text('Copy'),
//                 ),
//               ),
// 10.verticalSpace,              Expanded(
//                 child: OutlinedButton.icon(
//                   onPressed: () =>
//                       controller.deleteItem(item),
//                   icon: const Icon(Icons.delete),
//                   label: const Text('Delete'),
//                 ),
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }


import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../Data/model/TableModel/seat_model.dart';
import '../../Data/model/TableModel/table_model.dart';
import 'home_view_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     extendBodyBehindAppBar: false,
      body: SafeArea(
        child: Obx(() {
          if (controller.zones.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          final zone = controller.selectedZone;
          return Column(
            children: [
              zoneTabs(),
              Expanded(
                child: Container(
                  width: 1200.w,
                  height: 800.h,
                  color: HexColor(zone.color),
                  child: Stack(
                    children: zone.tables.map(draggableTable).toList(),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }


  Widget zoneTabs() {
    return Obx(() {
      return Row(
        children: List.generate(controller.zones.length, (index) {
          final zone = controller.zones[index];
          final isSelected = index == controller.selectedZoneIndex.value;
          return Expanded(
            child: GestureDetector(
              onTap: () => controller.selectedZoneIndex.value = index,
              child: Container(
                padding: const EdgeInsets.all(12),
                color: isSelected ? Colors.blue : Colors.grey.shade300,
                child: Text(
                  zone.name,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        }),
      );
    });
  }


  Widget draggableTable(TableModel table) {
    return Positioned(
      left: table.x,
      top: table.y,
      child: GestureDetector(
        onPanUpdate: table.draggable
            ? (details) =>
                controller.updateTablePosition(table, details.delta)
            : null,
        onTap: () {
          Get.snackbar(
            table.label,
            'Capacity: ${table.capacity}\nStatus: ${table.status}',
          );
        },
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            table.type == 'round'
                ? roundTable(table)
                : rectTable(table),
            ...seats(table),
          ],
        ),
      ),
    );
  }


  List<Widget> seats(TableModel table) {
    return table.seats.map((seat) {
      if (seat.angle != null && table.radius != null) {
        final rad = seat.angle! * math.pi / 180;

        final distance = table.radius! + 12;

        return Positioned(
          left: distance * math.cos(rad),
          top: distance * math.sin(rad),
          child: seatWidget(seat),
        );
      }

      if (seat.x != null && seat.y != null) {
        return Positioned(
          left: seat.x! * 1.4,
          top: seat.y! * 1.4,
          child: seatWidget(seat),
        );
      }

      return const SizedBox();
    }).toList();
  }

  Widget seatWidget(SeatModel seat) {
    return Container(
      width: 26.w,
      height: 26.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: seatColor(seat.status),
      ),
    );
  }


  Color seatColor(String? status) {
    final value = status?.toLowerCase().trim();

    if (value == 'occupied') {
      return Colors.pink.shade700;
    }

    if (value == 'reserved') {
      return Colors.pink.shade400; 
    }

    if (value == 'empty' || value == 'available') {
      return Colors.pink.shade200; 
    }

    return Colors.pink.shade300; 
  }


  Widget roundTable(TableModel table) {
    return Container(
      width: table.radius! * 2,
      height: table.radius! * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _tableStatusColor(table.status),
      ),
      alignment: Alignment.center,
      child: Text(table.label),
    );
  }

  Widget rectTable(TableModel table) {
    return Container(
      width: table.width,
      height: table.height,
      decoration: BoxDecoration(
        color: _tableStatusColor(table.status),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(table.label),
    );
  }

  Color _tableStatusColor(String status) {
    switch (status) {
      case 'available':
        return Colors.green;
      case 'occupied':
        return Colors.red;
      case 'reserved':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
