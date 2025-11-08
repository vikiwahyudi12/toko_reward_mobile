import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient({required this.dio});

  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    try {
      return await dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      print('ApiClient GET Error: $e');
      rethrow;
    }
  }

  Future<Response> put(String path,
      {required Map<String, dynamic> data}) async {
    try {
      return await dio.put(path, data: data);
    } on DioException catch (e) {
      print('ApiClient PUT Error: $e');
      rethrow;
    }
  }
}
