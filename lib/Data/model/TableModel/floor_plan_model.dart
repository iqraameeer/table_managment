
import 'zone_model.dart';

class FloorPlan {
  final double width;
  final double height;
  final List<ZoneModel> zones;

  FloorPlan({
    required this.width,
    required this.height,
    required this.zones,
  });

  factory FloorPlan.fromJson(Map<String, dynamic> json) {
    return FloorPlan(
      width: (json['canvasDimensions']['width']).toDouble(),
      height: (json['canvasDimensions']['height']).toDouble(),
      zones: (json['zones'] as List)
          .map((e) => ZoneModel.fromJson(e))
          .toList(),
    );
  }
}