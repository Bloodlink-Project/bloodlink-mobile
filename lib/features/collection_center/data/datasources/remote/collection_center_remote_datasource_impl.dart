import 'dart:convert';

import '../../../../../core/config.dart';
import '../../../../../core/error/exception.dart';
import '../../../../../core/network/http.dart';
import '../../models/collection_center_model.dart';
import 'collection_center_remote_datasource.dart';

class CollectionCenterRemoteDatasourceImpl
    extends CollectionCenterRemoteDatasource {
  final HttpClient client;
  final String _baseUrl;

  CollectionCenterRemoteDatasourceImpl({required this.client})
      : _baseUrl = '$apiBaseUrl/donation-centers';

  @override
  Future<List<CollectionCenterModel>> getAll() async {
    final response = await client.get(_baseUrl);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final rawList = decoded['items'];
      if (rawList == null || rawList is! List) {
        throw Exception('Expected a list but got: $rawList');
      }

      return rawList.map((e) => CollectionCenterModel.fromJson(e)).toList();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<CollectionCenterModel> getById(String id) async {
    final response = await client.get('$_baseUrl/$id');

    if (response.statusCode == 200) {
      return CollectionCenterModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }
}
