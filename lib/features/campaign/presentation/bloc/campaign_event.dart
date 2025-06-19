import 'package:equatable/equatable.dart';

sealed class CampaignEvent extends Equatable {
  const CampaignEvent();

  @override
  List<Object?> get props => [];
}

final class LoadAllCampaignsEvent extends CampaignEvent {}

final class GetSingleCampaignEvent extends CampaignEvent {
  final String id;

  const GetSingleCampaignEvent(this.id);

  @override
  List<Object> get props => [id];
}
