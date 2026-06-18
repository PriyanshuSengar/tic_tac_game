import 'package:flutter_bloc/flutter_bloc.dart';

import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameState.initial()) {
    on<MakeMove>(_makeMove);
    on<RestartGame>(_restartGame);
    on<ResetGame>(_resetGame);
  }

  void _makeMove(
    MakeMove event,
    Emitter<GameState> emit,
  ) {
    if (state.gameOver) return;

    if (state.board[event.index].isNotEmpty) return;

    List<String> updatedBoard = List.from(state.board);

    updatedBoard[event.index] = state.currentPlayer;

    String winner = _checkWinner(updatedBoard);

    bool draw =
        winner.isEmpty &&
        !updatedBoard.contains('');

    if (winner.isNotEmpty) {
      emit(
        state.copyWith(
          board: updatedBoard,
          winner: winner,
          gameOver: true,
        ),
      );
      return;
    }

    if (draw) {
      emit(
        state.copyWith(
          board: updatedBoard,
          isDraw: true,
          gameOver: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        board: updatedBoard,
        currentPlayer:
            state.currentPlayer == 'X'
                ? 'O'
                : 'X',
      ),
    );
  }

  void _restartGame(
    RestartGame event,
    Emitter<GameState> emit,
  ) {
    emit(GameState.initial());
  }

  void _resetGame(
    ResetGame event,
    Emitter<GameState> emit,
  ) {
    emit(GameState.initial());
  }

  String _checkWinner(
    List<String> board,
  ) {
    List<List<int>> patterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],

      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],

      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in patterns) {
      int a = pattern[0];
      int b = pattern[1];
      int c = pattern[2];

      if (board[a].isNotEmpty &&
          board[a] == board[b] &&
          board[b] == board[c]) {
        return board[a];
      }
    }

    return '';
  }
}