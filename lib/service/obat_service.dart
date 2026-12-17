import 'dart:convert';
import 'package:dio/dio.dart';
import '../model/obat.dart';

class ObatService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://de6e2c47-9441-484e-b45f-484318d123b2.mock.pstmn.io/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Obat>> listData() async {
    final Response response = await _dio.get('obat');
    final List data = response.data is String
        ? jsonDecode(response.data)
        : response.data as List;
    List<Obat> result = data.map((json) => Obat.fromJson(json)).toList();
    return result;
  }
}
