import 'package:equatable/equatable.dart';

import '../../domain/entities/campaign.dart';

sealed class CampaignState extends Equatable {
  const CampaignState();

  @override
  List<Object> get props => [];
}

final class CampaignInitialState extends CampaignState {}

final class CampaignLoadingState extends CampaignState {}

final class SingleCampaignLoadedState extends CampaignState {
  final Campaign campaign;

  const SingleCampaignLoadedState(this.campaign);

  @override
  List<Object> get props => [Campaign];
}

final class AllCampaignsLoadedState extends CampaignState {
  final List<Campaign> campaigns;

  const AllCampaignsLoadedState(this.campaigns);

  @override
  List<Object> get props => [campaigns];
}

final class CampaignErrorState extends CampaignState {
  final String message;

  const CampaignErrorState(this.message);

  @override
  List<Object> get props => [message];
}
