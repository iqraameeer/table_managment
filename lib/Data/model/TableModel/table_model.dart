import 'seat_model.dart';

class TableModel {
  final String id;
  final String label;
  final String type;
  final String status;
  double x;
  double y;
  final double? radius;
  final double? width;
  final double? height;
  final int capacity;
  final bool draggable;
  final List<SeatModel> seats;

  TableModel({
    required this.id,
    required this.label,
    required this.type,
    required this.status,
    required this.x,
    required this.y,
    this.radius,
    this.width,
    this.height,
    required this.capacity,
    required this.draggable,
    required this.seats,
  });

  factory TableModel.fromJson(Map<String, dynamic> json) {
    return TableModel(
      id: json['tableId'],
      label: json['label'],
      type: json['type'],
      status: json['status'],
      x: json['position']['x'].toDouble(),
      y: json['position']['y'].toDouble(),
      radius: json['size']['radius']?.toDouble(),
      width: json['size']['width']?.toDouble(),
      height: json['size']['height']?.toDouble(),
      capacity: json['capacity'],
      draggable: json['meta']['draggable'] ?? false,
      seats: (json['seats'] as List)
          .map((e) => SeatModel.fromJson(e))
          .toList(),
    );
  }
}
