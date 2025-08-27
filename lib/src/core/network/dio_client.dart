import 'package:dio/dio.dart';

class DioClient {
  DioClient._();
  static final instance = Dio(BaseOptions(
    baseUrl: 'https://zenlist.hack-ops.net',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 20),
    headers: {'Accept': 'application/json'},
  ));
}
