import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../cubit_total_hadiah/total_hadiah_cubit.dart';

class TotalHadiahDialog extends StatelessWidget {
  const TotalHadiahDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TotalHadiahCubit>()..fetchTotalHadiah(),
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: _buildTitle(context),
        content: _buildContent(),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Total Hadiah', style: TextStyle(fontWeight: FontWeight.bold)),
        IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Container(
      width: 300,
      child: BlocBuilder<TotalHadiahCubit, TotalHadiahState>(
        builder: (context, state) {
          if (state is TotalHadiahLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is TotalHadiahFailure) {
            return Center(child: Text('Gagal memuat: ${state.error}'));
          }
          if (state is TotalHadiahSuccess) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: state.rekap.length,
              itemBuilder: (context, index) {
                final item = state.rekap[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.nama,
                          style: TextStyle(color: Colors.grey[700])),
                      Text(
                        '${item.total} ${item.unit}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}
