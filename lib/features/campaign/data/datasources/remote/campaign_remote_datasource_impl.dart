import 'dart:convert';

import '../../../../../core/config.dart';
import '../../../../../core/error/exception.dart';
import '../../../../../core/network/http.dart';
import '../../models/campaign_model.dart';
import 'campaign_remote_datasource.dart';

class CampaignRemoteDatasourceImpl extends CampaignRemoteDatasource {
  final HttpClient client;
  final String _baseUrl;

  CampaignRemoteDatasourceImpl({required this.client})
      : _baseUrl = '$apiBaseUrl/campaigns';

  @override
  Future<List<CampaignModel>> getCampaigns() async {
    final response = await client.get('$_baseUrl/');

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final rawList = decoded['items'];
      if (rawList == null || rawList is! List) {
        throw Exception('Expected a list but got: $rawList');
      }

      return rawList.map((e) => CampaignModel.fromJson(e)).toList();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<CampaignModel> getCampaignById(String id) async {
    final response = await client.get('$_baseUrl/$id');

    if (response.statusCode == 200) {
      return CampaignModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }
}
