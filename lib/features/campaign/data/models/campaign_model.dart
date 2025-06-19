import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/campaign.dart';

part 'campaign_model.freezed.dart';
part 'campaign_model.g.dart';

@freezed
abstract class CampaignModel with _$CampaignModel {
  const factory CampaignModel({
    required String id,
    required String name,
    @JsonKey(name: 'solgan') required String slogan,
    @JsonKey(name: 'start_date') required DateTime startDate,
    @JsonKey(name: 'end_date') required DateTime endDate,
    @JsonKey(name: 'collection_center_id') String? collectionCenterId,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _CampaignModel;

  const CampaignModel._();

  factory CampaignModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignModelFromJson(json);

  Campaign toEntity() {
    return Campaign(
      id: id,
      name: name,
      slogan: slogan,
      startDate: startDate,
      endDate: endDate,
      collectionCenterId: collectionCenterId,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory CampaignModel.fromEntity(Campaign campaign) {
    return CampaignModel(
      id: campaign.id,
      name: campaign.name,
      slogan: campaign.slogan,
      startDate: campaign.startDate,
      endDate: campaign.endDate,
      collectionCenterId: campaign.collectionCenterId,
      isActive: campaign.isActive,
      createdAt: campaign.createdAt,
      updatedAt: campaign.updatedAt,
    );
  }
}
