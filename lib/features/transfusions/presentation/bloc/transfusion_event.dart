import 'package:equatable/equatable.dart';

sealed class TransfusionEvent extends Equatable {
  const TransfusionEvent();

  @override
  List<Object?> get props => [];
}

final class LoadAllTransfusionsEvent extends TransfusionEvent {}

final class GetSingleTransfusionEvent extends TransfusionEvent {
  final String id;

  const GetSingleTransfusionEvent(this.id);

  @override
  List<Object> get props => [id];
}
