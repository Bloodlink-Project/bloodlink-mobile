import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase.dart';
import '../../../auth/domain/domain.dart';
import '../../domain/domain.dart';

import 'transfusion_event.dart';
import 'transfusion_state.dart';

export 'transfusion_event.dart';
export 'transfusion_state.dart';

class TransfusionBloc extends Bloc<TransfusionEvent, TransfusionState> {
  final GetTransfusionById getTransfusion;
  final GetTransfusions getAllTransfusions;
  final GetCurrentUser getCurrentUser;

  TransfusionBloc({
    required this.getTransfusion,
    required this.getAllTransfusions,
    required this.getCurrentUser,
  }) : super(TransfusionInitialState()) {
    on<GetSingleTransfusionEvent>(_getTransfusion);
    on<LoadAllTransfusionsEvent>(_getAllTransfusions);
  }

  Future<void> _getTransfusion(
      GetSingleTransfusionEvent event, Emitter<TransfusionState> emit) async {
    emit(TransfusionLoadingState());

    final result = await getTransfusion(GetTransfusionParams(event.id));
    result.fold(
      (failure) => emit(TransfusionErrorState(failure.toString())),
      (transfusion) => emit(SingleTransfusionLoadedState(transfusion)),
    );
  }

  Future<void> _getAllTransfusions(
      LoadAllTransfusionsEvent event, Emitter<TransfusionState> emit) async {
    emit(TransfusionLoadingState());

    final userResult = await getCurrentUser(NoParams());
    if (userResult.isLeft()) {
      emit(TransfusionErrorState('User not found'));
      return;
    }

    final user = userResult.getOrElse(() => throw Exception('User not found'));

    final result = await getAllTransfusions(GetAllTransfusionParams(user.id));

    result.fold(
      (failure) => emit(TransfusionErrorState(failure.toString())),
      (transfusions) {
        emit(AllTransfusionsLoadedState(transfusions));
      },
    );
  }
}
