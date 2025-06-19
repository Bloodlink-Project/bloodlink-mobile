import 'dart:developer' as console;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase.dart';
import '../../../auth/domain/domain.dart';
import '../../domain/domain.dart';

import 'campaign_event.dart';
import 'campaign_state.dart';

export 'campaign_event.dart';
export 'campaign_state.dart';

class CampaignBloc extends Bloc<CampaignEvent, CampaignState> {
  final GetCampaignById getCampaign;
  final GetCampaigns getAllCampaigns;
  final GetCurrentUser getCurrentUser;

  CampaignBloc({
    required this.getCampaign,
    required this.getAllCampaigns,
    required this.getCurrentUser,
  }) : super(CampaignInitialState()) {
    on<GetSingleCampaignEvent>(_getCampaign);
    on<LoadAllCampaignsEvent>(_getAllCampaigns);
  }

  Future<void> _getCampaign(
      GetSingleCampaignEvent event, Emitter<CampaignState> emit) async {
    emit(CampaignLoadingState());

    final result = await getCampaign(GetCampaignParams(event.id));
    result.fold(
      (failure) => emit(CampaignErrorState(failure.toString())),
      (campaign) => emit(SingleCampaignLoadedState(campaign)),
    );
  }

  Future<void> _getAllCampaigns(
      LoadAllCampaignsEvent event, Emitter<CampaignState> emit) async {
    emit(CampaignLoadingState());

    final result = await getAllCampaigns(NoParams());
    ;
    console.log('Campaigns fetched: ${result.isRight()}');
    result.fold(
      (failure) => emit(CampaignErrorState(failure.toString())),
      (campaigns) => emit(AllCampaignsLoadedState(campaigns)),
    );
  }
}
