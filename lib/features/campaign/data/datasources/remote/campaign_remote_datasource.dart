import '../../models/campaign_model.dart';

abstract class CampaignRemoteDatasource {
  Future<List<CampaignModel>> getCampaigns();
  Future<CampaignModel> getCampaignById(String id);
}
