import 'package:equatable/equatable.dart';

import '../../domain/entities/transfusion.dart';

sealed class TransfusionState extends Equatable {
  const TransfusionState();

  @override
  List<Object> get props => [];
}

final class TransfusionInitialState extends TransfusionState {}

final class TransfusionLoadingState extends TransfusionState {}

final class SingleTransfusionLoadedState extends TransfusionState {
  final Transfusion transfusion;

  const SingleTransfusionLoadedState(this.transfusion);

  @override
  List<Object> get props => [transfusion];
}

final class AllTransfusionsLoadedState extends TransfusionState {
  final List<Transfusion> transfusions;

  const AllTransfusionsLoadedState(this.transfusions);

  @override
  List<Object> get props => [transfusions];
}

final class TransfusionErrorState extends TransfusionState {
  final String message;

  const TransfusionErrorState(this.message);

  @override
  List<Object> get props => [message];
}
