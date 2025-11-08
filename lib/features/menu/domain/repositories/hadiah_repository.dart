import '../../data/models/customer_model.dart';
import '../../data/models/customer_tth_model.dart';
import '../../data/models/rekap_hadiah_model.dart';

abstract class HadiahRepository {
  Future<List<Customer>> getDaftarHadiah({String? namaToko});

  Future<List<RekapHadiah>> getRekapTotalHadiah();

  Future<CustomerTTH> konfirmasiHadiah({
    required int tthId,
    required bool status,
    String? reason,
  });
}
