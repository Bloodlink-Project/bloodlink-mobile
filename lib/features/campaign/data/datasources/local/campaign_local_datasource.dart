import '../../models/campaign_model.dart';

abstract class CampaignLocalDatasource {
  Future<void> clear();
  Future<CampaignModel> getCampaign();
  Future<void> cacheCampaign(CampaignModel campaign);
}
