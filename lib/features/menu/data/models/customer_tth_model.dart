import 'package:equatable/equatable.dart';

class CustomerTTH extends Equatable {
  final int id;
  final String ttotTtpNo;
  final int received;

  final String failedReason;

  const CustomerTTH({
    required this.id,
    required this.ttotTtpNo,
    required this.received,
    required this.failedReason,
  });

  factory CustomerTTH.fromJson(Map<String, dynamic> json) {
    return CustomerTTH(
      id: json['ID'],
      ttotTtpNo: json['TTOTTPNo'],
      received: json['Received'],
      failedReason: json['FailedReason'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, ttotTtpNo, received, failedReason];
}
