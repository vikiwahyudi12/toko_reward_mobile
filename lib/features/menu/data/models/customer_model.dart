import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'customer_tth_model.dart';

class Customer extends Equatable {
  final String custID;
  final String name;
  final String address;
  final String phoneNo;
  final List<CustomerTTH> tthDocuments;

  const Customer({
    required this.custID,
    required this.name,
    required this.address,
    required this.phoneNo,
    required this.tthDocuments,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    var tthList = (json['tth_documents'] as List)
        .map((tthJson) => CustomerTTH.fromJson(tthJson))
        .toList();

    return Customer(
      custID: json['CustID'],
      name: json['Name'],
      address: json['Address'],
      phoneNo: json['PhoneNo'],
      tthDocuments: tthList,
    );
  }

  String get overallStatusText {
    if (tthDocuments.isEmpty) return "Tidak Ada Hadiah";

    if (tthDocuments.every((tth) => tth.received == 1)) {
      return "Sudah Diterima";
    }

    if (tthDocuments
        .any((tth) => tth.received == 0 && tth.failedReason.isNotEmpty)) {
      return "Gagal Diterima";
    }

    return "Belum Diberikan";
  }

  Color get overallStatusColor {
    if (tthDocuments.every((tth) => tth.received == 1)) {
      return Colors.green;
    }
    if (tthDocuments
        .any((tth) => tth.received == 0 && tth.failedReason.isNotEmpty)) {
      return Colors.red;
    }
    return Colors.blue;
  }

  Customer copyWith({
    String? custID,
    String? name,
    String? address,
    String? phoneNo,
    List<CustomerTTH>? tthDocuments,
  }) {
    return Customer(
      custID: custID ?? this.custID,
      name: name ?? this.name,
      address: address ?? this.address,
      phoneNo: phoneNo ?? this.phoneNo,
      tthDocuments: tthDocuments ?? this.tthDocuments,
    );
  }

  @override
  List<Object?> get props => [custID, name, address, phoneNo, tthDocuments];
}
