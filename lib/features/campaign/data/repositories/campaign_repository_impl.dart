import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/http.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/campaign.dart';
import '../../domain/repositories/campaign_repository.dart';
import '../datasources/local/campaign_local_datasource.dart';
import '../datasources/remote/campaign_remote_datasource.dart';

class CampaignRepositoryImpl implements CampaignRepository {
  final CampaignRemoteDatasource remoteDataSource;
  final CampaignLocalDatasource localDataSource;
  final NetworkInfo networkInfo;
  final HttpClient client;

  CampaignRepositoryImpl({
    required this.client,
    required this.networkInfo,
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Campaign>>> getCampaigns() async {
    try {
      final campaignModels = await remoteDataSource.getCampaigns();
      final campaigns =
          campaignModels.map<Campaign>((model) => model.toEntity()).toList();

      return Right(campaigns);
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }

  @override
  Future<Either<Failure, Campaign>> getCampaignById(String id) async {
    try {
      final campaign = await remoteDataSource.getCampaignById(id);
      return Right(campaign.toEntity());
    } on ServerException {
      return Left(ServerFailure('Server failure'));
    }
  }
}
