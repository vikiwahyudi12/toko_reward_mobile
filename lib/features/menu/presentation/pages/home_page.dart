import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toko_reward/core/utils/app_colors.dart';

import '../hadiah_cubit/hadiah_cubit.dart';
import '../widgets/toko_card.dart';
import '../widgets/total_hadiah_dialog.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<HadiahCubit, HadiahState>(
          buildWhen: (prev, curr) =>
              prev.allStoreNames != curr.allStoreNames ||
              prev.selectedStore != curr.selectedStore,
          builder: (context, state) {
            return _buildFilterDropdown(
              context: context,
              allNames: state.allStoreNames,
              selectedName: state.selectedStore,
            );
          },
        ),
        actions: [
          _buildTotalHadiahButton(context),
          const SizedBox(width: 16),
        ],
        elevation: 0,
        backgroundColor: Colors.grey[100],
      ),
      body: Container(
        color: Colors.grey[100],
        child: BlocBuilder<HadiahCubit, HadiahState>(
          buildWhen: (prev, curr) =>
              prev is! HadiahSuccess ||
              curr is! HadiahSuccess ||
              prev.customers != curr.customers,
          builder: (context, state) {
            if (state is HadiahLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is HadiahFailure) {
              return Center(child: Text("Error: ${state.error}"));
            }
            if (state is HadiahSuccess) {
              if (state.customers.isEmpty) {
                if (state.selectedStore != null &&
                    state.selectedStore != "Semua Toko") {
                  return Center(
                      child: Text(
                          "Toko \"${state.selectedStore}\" tidak ditemukan."));
                }
                return Center(child: Text("Tidak ada data hadiah."));
              }
              return ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: state.customers.length,
                itemBuilder: (context, index) {
                  return TokoCard(customer: state.customers[index]);
                },
              );
            }
            return Center(child: Text("Memuat data..."));
          },
        ),
      ),
    );
  }

  Widget _buildFilterDropdown({
    required BuildContext context,
    required List<String> allNames,
    required String? selectedName,
  }) {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: Colors.grey[600]),
          value: selectedName ?? (allNames.isNotEmpty ? allNames.first : null),
          hint: Row(
            children: [
              Icon(Icons.store, color: Colors.grey[600], size: 20),
              const SizedBox(width: 8),
              Text("Memuat toko..."),
            ],
          ),
          items: allNames.map((String name) {
            return DropdownMenuItem<String>(
              value: name,
              child: Row(
                children: [
                  Icon(Icons.store, color: Colors.grey[600], size: 20),
                  const SizedBox(width: 8),
                  Text(name),
                ],
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue == null) return;

            context.read<HadiahCubit>().fetchDaftarHadiah(
                  namaToko: newValue == "Semua Toko" ? null : newValue,
                );
          },
        ),
      ),
    );
  }

  Widget _buildTotalHadiahButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        showDialog(
          context: context,
          builder: (dialogContext) => TotalHadiahDialog(),
        );
      },
      icon: Icon(Icons.card_giftcard, size: 18),
      label: Text("Total Hadiah"),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accentColor,
        foregroundColor: Colors.white,
      ),
    );
  }
}
