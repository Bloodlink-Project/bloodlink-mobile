import 'dart:convert';
import 'dart:developer';

import '../../../../../core/config.dart';
import '../../../../../core/error/exception.dart';
import '../../../../../core/network/http.dart';
import '../../models/transfusion_model.dart';
import 'transfusion_remote_datasource.dart';

class TransfusionRemoteDatasourceImpl extends TransfusionRemoteDatasource {
  final HttpClient client;
  final String _baseUrl;

  TransfusionRemoteDatasourceImpl({required this.client})
      : _baseUrl = '$apiBaseUrl/transfusions';

  @override
  Future<List<TransfusionModel>> getAll(String donorId) async {
    final response = await client.get('$_baseUrl/donors/$donorId');

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final rawList = decoded['items'];
      if (rawList == null || rawList is! List) {
        throw Exception('Expected a list but got: $rawList');
      }

      return rawList.map((e) => TransfusionModel.fromJson(e)).toList();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<TransfusionModel> getById(String id) async {
    final response = await client.get('$_baseUrl/$id');

    if (response.statusCode == 200) {
      return TransfusionModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }
}
