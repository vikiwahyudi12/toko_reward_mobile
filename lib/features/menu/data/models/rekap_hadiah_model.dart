import 'package:equatable/equatable.dart';

class RekapHadiah extends Equatable {
  final String nama;
  final int total;
  final String unit;

  const RekapHadiah({
    required this.nama,
    required this.total,
    required this.unit,
  });

  @override
  List<Object?> get props => [nama, total, unit];
}
