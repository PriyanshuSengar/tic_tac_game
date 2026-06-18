  import 'package:equatable/equatable.dart';

class GameState extends Equatable {
  final List<String> board;
  final String currentPlayer;
  final String winner;
  final bool isDraw;
  final bool gameOver;

  const GameState({
    required this.board,
    required this.currentPlayer,
    required this.winner,
    required this.isDraw,
    required this.gameOver,
  });

  factory GameState.initial() {
    return const GameState(
      board: ['', '', '', '', '', '', '', '', ''],
      currentPlayer: 'X',
      winner: '',
      isDraw: false,
      gameOver: false,
    );
  }

  GameState copyWith({
    List<String>? board,
    String? currentPlayer,
    String? winner,
    bool? isDraw,
    bool? gameOver,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      winner: winner ?? this.winner,
      isDraw: isDraw ?? this.isDraw,
      gameOver: gameOver ?? this.gameOver,
    );
  }

  @override
  List<Object?> get props => [
        board,
        currentPlayer,
        winner,
        isDraw,
        gameOver,
      ];
}