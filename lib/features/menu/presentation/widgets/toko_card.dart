import 'package:flutter/material.dart';
import 'package:toko_reward/core/utils/app_colors.dart';

import '../../data/models/customer_model.dart';
import '../../data/models/customer_tth_model.dart';
import 'konfirmasi_dialog_helper.dart';

class TokoCard extends StatelessWidget {
  final Customer customer;

  const TokoCard({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    final status = customer.overallStatusText;
    final statusColor = customer.overallStatusColor;

    return Card(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(customer.name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(status,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: statusColor)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoRow(context, Icons.location_on, customer.address),
                const SizedBox(width: 8),
                _buildInfoRow(context, Icons.phone, customer.phoneNo),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              children: customer.tthDocuments
                  .map((tth) => _buildTTHRow(context, tth))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTTHRow(BuildContext context, CustomerTTH tth) {
    final bool sudahDiterima = tth.received == 1;

    return Container(
      margin: EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: sudahDiterima
            ? null
            : () {
                showAksiPilihanDialog(context, tth.id);
              },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: sudahDiterima ? Colors.grey[300] : AppColors.cardColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const Center(
                child: Text(
                  '🎁',
                  style: TextStyle(fontSize: 24),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                tth.ttotTtpNo,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: sudahDiterima ? Colors.grey[700] : AppColors.textPrimary,
                  decoration: sudahDiterima ? TextDecoration.lineThrough : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.25,
          child: Text(
            text,
            style: TextStyle(color: Colors.grey[700], fontSize: 12),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
