import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/campaign.dart';
import '../repositories/campaign_repository.dart';

class GetCampaignById implements UseCase<Campaign, GetCampaignParams> {
  final CampaignRepository repository;

  const GetCampaignById(this.repository);

  @override
  Future<Either<Failure, Campaign>> call(GetCampaignParams params) async {
    return await repository.getCampaignById(params.id);
  }
}

class GetCampaignParams {
  final String id;

  const GetCampaignParams(this.id);
}
