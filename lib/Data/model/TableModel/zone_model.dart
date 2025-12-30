import 'table_model.dart';

class ZoneModel {
  final String id;
  final String name;
  final String color;
  final List<TableModel> tables;

  ZoneModel({
    required this.id,
    required this.name,
    required this.color,
    required this.tables,
  });

  factory ZoneModel.fromJson(Map<String, dynamic> json) {
    return ZoneModel(
      id: json['zoneId'],
      name: json['name'],
      color: json['color'],
      tables: (json['tables'] as List)
          .map((e) => TableModel.fromJson(e))
          .toList(),
    );
  }
}
