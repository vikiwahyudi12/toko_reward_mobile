import '../../domain/repositories/hadiah_repository.dart';
import '../datasources/hadiah_remote_data_source.dart';
import '../models/customer_model.dart';
import '../models/customer_tth_model.dart';
import '../models/rekap_hadiah_model.dart';
import '../models/total_hadiah_model.dart';

class HadiahRepositoryImpl implements HadiahRepository {
  final HadiahRemoteDataSource remoteDataSource;

  HadiahRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Customer>> getDaftarHadiah({String? namaToko}) {
    return remoteDataSource.getDaftarHadiah(namaToko: namaToko);
  }

  @override
  Future<List<RekapHadiah>> getRekapTotalHadiah() async {
    try {
      final results = await Future.wait([
        remoteDataSource.getConfigHadiah(),
        remoteDataSource.getTotalHadiah(),
      ]);

      final configList = results[0] as List<String>;
      final totalData = results[1] as List<TotalHadiahModel>;

      final totalDataMap = {for (var item in totalData) item.jenis: item};

      List<RekapHadiah> rekapList = [];
      for (String configNama in configList) {
        final data = totalDataMap[configNama];

        int total = 0;
        String unit = "";

        if (data != null) {
          total = data.totalQty;
          unit = data.unit;
        } else {
          if (configNama.toLowerCase().contains("emas")) {
            unit = "Buah";
          } else if (configNama.toLowerCase().contains("voucher")) {
            unit = "Lembar";
          }
        }

        rekapList.add(RekapHadiah(
          nama: configNama,
          total: total,
          unit: unit,
        ));
      }

      return rekapList;
    } catch (e) {
      print('Error getRekapTotalHadiah: $e');
      rethrow;
    }
  }

  @override
  Future<CustomerTTH> konfirmasiHadiah({
    required int tthId,
    required bool status,
    String? reason,
  }) {
    return remoteDataSource.konfirmasiHadiah(
      tthId: tthId,
      status: status,
      reason: reason,
    );
  }
}
