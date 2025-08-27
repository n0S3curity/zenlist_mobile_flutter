import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import './models/list_item.dart';

class ListRepository {
  final Dio _dio = DioClient.instance;

  Future<List<ListItem>> fetchList() async {
    final res = await _dio.get('/api/list');
    final data = res.data as List<dynamic>;
    return data.map((e) => ListItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> setDone(int id, bool done) => _dio.patch('/api/list/$id', data: {'done': done});
  Future<void> updateQty(int id, int quantity) => _dio.patch('/api/list/$id', data: {'quantity': quantity});
  Future<void> deleteItem(int id) => _dio.delete('/api/list/$id');
}
