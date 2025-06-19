import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase.dart';
import '../entities/campaign.dart';
import '../repositories/campaign_repository.dart';

class GetCampaigns implements UseCase<List<Campaign>, NoParams> {
  final CampaignRepository repository;

  const GetCampaigns(this.repository);

  @override
  Future<Either<Failure, List<Campaign>>> call(NoParams params) async {
    return await repository.getCampaigns();
  }
}
