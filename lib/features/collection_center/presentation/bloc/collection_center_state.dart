import 'package:equatable/equatable.dart';

import '../../domain/entities/collection_center.dart';

sealed class CollectionCenterState extends Equatable {
  const CollectionCenterState();

  @override
  List<Object> get props => [];
}

final class CollectionCenterInitialState extends CollectionCenterState {}

final class CollectionCenterLoadingState extends CollectionCenterState {}

final class SingleCollectionCenterLoadedState extends CollectionCenterState {
  final CollectionCenter collectionCenter;

  const SingleCollectionCenterLoadedState(this.collectionCenter);

  @override
  List<Object> get props => [collectionCenter];
}

final class AllCollectionCentersLoadedState extends CollectionCenterState {
  final List<CollectionCenter> collectionCenters;

  const AllCollectionCentersLoadedState(this.collectionCenters);

  @override
  List<Object> get props => [collectionCenters];
}

class CollectionCentersSearchState extends CollectionCenterState {
  final List<CollectionCenter> filteredCenters;
  final List<CollectionCenter> collectionCenters;

  const CollectionCentersSearchState({
    required this.filteredCenters,
    required this.collectionCenters,
  });

  @override
  List<Object> get props => [filteredCenters, collectionCenters];
}

final class CollectionCenterErrorState extends CollectionCenterState {
  final String message;

  const CollectionCenterErrorState(this.message);

  @override
  List<Object> get props => [message];
}
