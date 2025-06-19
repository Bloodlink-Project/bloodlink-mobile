import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/error/exception.dart';
import '../../models/campaign_model.dart';
import 'campaign_local_datasource.dart';

class CampaignLocalDatasourceImpl implements CampaignLocalDatasource {
  final String CACHED_CAMPAIGN = 'CACHED_CAMPAIGN';

  final SharedPreferences sharedPreferences;

  const CampaignLocalDatasourceImpl({required this.sharedPreferences});

  @override
  Future<void> clear() async {
    await sharedPreferences.clear();
  }

  @override
  Future<CampaignModel> getCampaign() async {
    final jsonString = sharedPreferences.getString(CACHED_CAMPAIGN);
    if (jsonString != null) {
      return CampaignModel.fromJson(json.decode(jsonString));
    } else {
      throw CacheException(message: 'No Campaign found in cache');
    }
  }

  @override
  Future<void> cacheCampaign(CampaignModel Campaign) async {
    await sharedPreferences.setString(
      CACHED_CAMPAIGN,
      json.encode(Campaign.toJson()),
    );
  }
}
