import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase.dart';
import '../../../auth/domain/domain.dart';

import '../../domain/entities/collection_center.dart';
import '../../domain/usecases/get_collection_center_by_id.dart';
import '../../domain/usecases/get_collection_centers.dart';

import 'collection_center_event.dart';
import 'collection_center_state.dart';

export 'collection_center_event.dart';
export 'collection_center_state.dart';

class CollectionCenterBloc
    extends Bloc<CollectionCenterEvent, CollectionCenterState> {
  final GetCollectionCenterById getCollectionCenter;
  final GetCollectionCenters getAllCollectionCenters;
  final GetCurrentUser getCurrentUser;

  CollectionCenterBloc({
    required this.getCollectionCenter,
    required this.getAllCollectionCenters,
    required this.getCurrentUser,
  }) : super(CollectionCenterInitialState()) {
    on<GetSingleCollectionCenterEvent>(_getCollectionCenter);
    on<LoadAllCollectionCentersEvent>(_getAllCollectionCenters);
    on<SearchCollectionCentersEvent>(_filterCollectionCenters);
  }

  Future<void> _getCollectionCenter(GetSingleCollectionCenterEvent event,
      Emitter<CollectionCenterState> emit) async {
    emit(CollectionCenterLoadingState());

    final result =
        await getCollectionCenter(GetCollectionCenterParams(event.id));
    result.fold(
      (failure) => emit(CollectionCenterErrorState(failure.toString())),
      (transfusion) => emit(SingleCollectionCenterLoadedState(transfusion)),
    );
  }

  Future<void> _getAllCollectionCenters(LoadAllCollectionCentersEvent event,
      Emitter<CollectionCenterState> emit) async {
    emit(CollectionCenterLoadingState());

    final result = await getAllCollectionCenters(NoParams());

    result.fold(
      (failure) => emit(CollectionCenterErrorState(failure.toString())),
      (centers) {
        emit(AllCollectionCentersLoadedState(centers));
      },
    );
  }

  Future<void> _filterCollectionCenters(SearchCollectionCentersEvent event,
      Emitter<CollectionCenterState> emit) async {
    List<CollectionCenter> centers = [];

    if (state is AllCollectionCentersLoadedState) {
      centers = (state as AllCollectionCentersLoadedState).collectionCenters;
    } else if (state is CollectionCentersSearchState) {
      centers = (state as CollectionCentersSearchState).collectionCenters;
    }

    emit(CollectionCentersSearchState(
      filteredCenters: centers.where((center) {
        return event.query.isNotEmpty &&
            (center.location
                    .toLowerCase()
                    .contains(event.query.toLowerCase()) ||
                center.name.toLowerCase().contains(event.query.toLowerCase()));
      }).toList(),
      collectionCenters: centers,
    ));
  }
}
