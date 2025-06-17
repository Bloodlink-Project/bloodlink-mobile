import 'package:equatable/equatable.dart';

sealed class CollectionCenterEvent extends Equatable {
  const CollectionCenterEvent();

  @override
  List<Object?> get props => [];
}

final class LoadAllCollectionCentersEvent extends CollectionCenterEvent {}

final class GetSingleCollectionCenterEvent extends CollectionCenterEvent {
  final String id;

  const GetSingleCollectionCenterEvent(this.id);

  @override
  List<Object> get props => [id];
}

class SearchCollectionCentersEvent extends CollectionCenterEvent {
  final String query;

  const SearchCollectionCentersEvent({required this.query});

  @override
  List<Object> get props => [query];
}
