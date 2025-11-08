import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/customer_model.dart';
import '../../data/models/customer_tth_model.dart';
import '../../domain/repositories/hadiah_repository.dart';

part 'hadiah_state.dart';

class HadiahCubit extends Cubit<HadiahState> {
  final HadiahRepository repository;

  List<String> _allStoreNamesCache = [];

  HadiahCubit({required this.repository}) : super(HadiahInitial());

  void fetchDaftarHadiah({String? namaToko}) async {
    try {
      emit(HadiahLoading(
        allStoreNames: _allStoreNamesCache,
        selectedStore: namaToko ??
            (_allStoreNamesCache.isNotEmpty ? _allStoreNamesCache.first : null),
      ));

      final customers = await repository.getDaftarHadiah(namaToko: namaToko);

      if (namaToko == null) {
        _allStoreNamesCache = customers.map((c) => c.name).toList();

        _allStoreNamesCache.insert(0, "Semua Toko");
      }

      emit(HadiahSuccess(
        customers,
        allStoreNames: _allStoreNamesCache,
        selectedStore: namaToko ?? "Semua Toko",
      ));
    } catch (e) {
      emit(HadiahFailure(
        e.toString(),
        allStoreNames: _allStoreNamesCache,
        selectedStore: namaToko ?? "Semua Toko",
      ));
    }
  }

  Future<void> konfirmasiHadiah({
    required int tthId,
    required bool status,
    String? reason,
  }) async {
    final currentState = state;
    if (currentState is! HadiahSuccess) return;

    emit(HadiahLoading(
      allStoreNames: currentState.allStoreNames,
      selectedStore: currentState.selectedStore,
    ));

    try {
      final updatedTTH = await repository.konfirmasiHadiah(
        tthId: tthId,
        status: status,
        reason: reason,
      );

      final List<Customer> updatedCustomerList =
          List.from(currentState.customers);
      for (int i = 0; i < updatedCustomerList.length; i++) {
        final customer = updatedCustomerList[i];
        final tthIndex =
            customer.tthDocuments.indexWhere((tth) => tth.id == tthId);

        if (tthIndex != -1) {
          final List<CustomerTTH> newTthList = List.from(customer.tthDocuments);
          newTthList[tthIndex] = updatedTTH;
          updatedCustomerList[i] = customer.copyWith(tthDocuments: newTthList);
          break;
        }
      }

      emit(HadiahSuccess(
        updatedCustomerList,
        allStoreNames: currentState.allStoreNames,
        selectedStore: currentState.selectedStore,
      ));
    } catch (e) {
      print("Error Konfirmasi: $e");

      emit(HadiahFailure(
        e.toString(),
        allStoreNames: currentState.allStoreNames,
        selectedStore: currentState.selectedStore,
      ));
    }
  }
}
