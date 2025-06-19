import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/campaign.dart';

abstract class CampaignRepository {
  Future<Either<Failure, List<Campaign>>> getCampaigns();
  Future<Either<Failure, Campaign>> getCampaignById(String id);
  // Future<Either<Failure, Unit>> createCampaign(Campaign campaign);
  // Future<Either<Failure, Unit>> updateCampaign(Campaign campaign);
  // Future<Either<Failure, Unit>> deleteCampaign(String id);
}
