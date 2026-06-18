import 'package:equatable/equatable.dart';

abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object?> get props => [];
}

class MakeMove extends GameEvent {
  final int index;

  const MakeMove(this.index);

  @override
  List<Object?> get props => [index];
}

class RestartGame extends GameEvent {}

class ResetGame extends GameEvent {}