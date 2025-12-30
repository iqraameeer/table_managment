class SeatModel {
  final String id;
  final double? angle;
  final double? x;
  final double? y;
  final String status;

  SeatModel({
    required this.id,
    this.angle,
    this.x,
    this.y,
    required this.status,
  });

  factory SeatModel.fromJson(Map<String, dynamic> json) {
    return SeatModel(
      id: json['seatId'],
      angle: json['angle']?.toDouble(),
      x: json['position']?['x']?.toDouble(),
      y: json['position']?['y']?.toDouble(),
      status: json['status'],
    );
  }
}
