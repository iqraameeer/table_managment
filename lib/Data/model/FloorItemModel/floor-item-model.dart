import 'package:flutter/material.dart';

class FloorItem {
  String id;
  String type;
  Offset position;
  String shape;
  int? capacity;
  Color color;
  double size;

  FloorItem({
    required this.id,
    required this.type,
    required this.position,
    this.shape = 'square',
    this.capacity,
    this.color = Colors.brown,
    this.size = 60,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'position': {'x': position.dx, 'y': position.dy},
      'shape': shape,
      'capacity': capacity,
      'color': color.value,
      'size': size,
    };
  }
}