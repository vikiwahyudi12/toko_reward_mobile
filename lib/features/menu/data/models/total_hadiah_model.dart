import 'package:equatable/equatable.dart';

class TotalHadiahModel extends Equatable {
  final String jenis;
  final String unit;
  final int totalQty;

  const TotalHadiahModel({
    required this.jenis,
    required this.unit,
    required this.totalQty,
  });

  factory TotalHadiahModel.fromJson(Map<String, dynamic> json) {
    return TotalHadiahModel(
      jenis: json['Jenis'],
      unit: json['Unit'],
      totalQty: int.tryParse(json['total_qty'].toString()) ?? 0,
    );
  }

  @override
  List<Object?> get props => [jenis, unit, totalQty];
}
