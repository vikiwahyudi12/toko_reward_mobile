import '../../../../core/services/api_client.dart';
import '../models/customer_model.dart';
import '../models/customer_tth_model.dart';
import '../models/total_hadiah_model.dart';

abstract class HadiahRemoteDataSource {
  Future<List<Customer>> getDaftarHadiah({String? namaToko});

  Future<List<String>> getConfigHadiah();

  Future<List<TotalHadiahModel>> getTotalHadiah();

  Future<CustomerTTH> konfirmasiHadiah({
    required int tthId,
    required bool status,
    String? reason,
  });
}

class HadiahRemoteDataSourceImpl implements HadiahRemoteDataSource {
  final ApiClient apiClient;

  HadiahRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<Customer>> getDaftarHadiah({String? namaToko}) async {
    final queryParams = <String, dynamic>{};
    if (namaToko != null && namaToko.isNotEmpty) {
      queryParams['nama_toko'] = namaToko;
    }
    try {
      final response =
          await apiClient.get('/hadiah', queryParameters: queryParams);
      return (response.data as List)
          .map((json) => Customer.fromJson(json))
          .toList();
    } catch (e) {
      print('Error getDaftarHadiah: $e');
      rethrow;
    }
  }

  @override
  Future<List<String>> getConfigHadiah() async {
    try {
      final response = await apiClient.get('/config-hadiah');

      return (response.data as List).map((item) => item.toString()).toList();
    } catch (e) {
      print('Error getConfigHadiah: $e');
      rethrow;
    }
  }

  @override
  Future<List<TotalHadiahModel>> getTotalHadiah() async {
    try {
      final response = await apiClient.get('/total-hadiah');
      return (response.data as List)
          .map((json) => TotalHadiahModel.fromJson(json))
          .toList();
    } catch (e) {
      print('Error getTotalHadiah: $e');
      rethrow;
    }
  }

  @override
  Future<CustomerTTH> konfirmasiHadiah({
    required int tthId,
    required bool status,
    String? reason,
  }) async {
    try {
      final response = await apiClient.put(
        '/konfirmasi-tth',
        data: {
          'tth_id': tthId,
          'status': status,
          'reason': reason,
        },
      );

      return CustomerTTH.fromJson(response.data);
    } catch (e) {
      print('Error konfirmasiHadiah: $e');
      rethrow;
    }
  }
}
