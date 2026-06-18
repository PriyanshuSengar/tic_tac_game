import 'package:error/bloc/auth/auth_bloc.dart';
import 'package:error/bloc/auth/auth_event.dart';
import 'package:error/bloc/game/game_bloc.dart';
import 'package:error/bloc/game/game_event.dart';
import 'package:error/bloc/game/game_state.dart';
import 'package:error/widgets/game_tile.dart.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GameBloc, GameState>(
      listener: (context, state) {
        if (state.gameOver) {
          showDialog(
            context: context,
            builder: (_) {
              return AlertDialog(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                title: Text(
                  state.isDraw ? 'Draw' : 'Winner',
                  style: const TextStyle(
                    color: Color(0xff1E293B),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                content: Text(
                  state.isDraw ? 'Nobody won' : '${state.winner} Wins!',
                  style: const TextStyle(color: Colors.black54),
                ),

                actions: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff6366F1),
                    ),

                    onPressed: () {
                      context.read<GameBloc>().add(RestartGame());

                      Navigator.pop(context);
                    },

                    child: const Text(
                      'Play Again',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              );
            },
          );
        }
      },

      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xffF5F7FB),

          appBar: AppBar(
            backgroundColor: const Color(0xffF5F7FB),

            // elevation: 0,
            centerTitle: true,

            title: const Text(
              "Tic Tac Toe",

              style: TextStyle(
                color: Color(0xff1E293B),

                fontSize: 28,

                fontWeight: FontWeight.bold,
              ),
            ),

            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),

                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(14),

                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10),
                    ],
                  ),

                  child: IconButton(
                    onPressed: () {
                      context.read<AuthBloc>().add(LogoutRequested());
                    },

                    icon: const Icon(Icons.logout, color: Color(0xff6366F1)),
                  ),
                ),
              ),
            ],
          ),

          body: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,

                    vertical: 14,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(18),

                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 15),
                    ],
                  ),

                  child: Text(
                    state.gameOver
                        ? state.isDraw
                              ? 'Game Draw'
                              : '${state.winner} Won'
                        : 'Current Turn : ${state.currentPlayer}',

                    style: const TextStyle(
                      fontSize: 24,

                      color: Color(0xff1E293B),

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(28),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,

                          blurRadius: 20,

                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: 9,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,

                            crossAxisSpacing: 10,

                            mainAxisSpacing: 10,
                          ),

                      itemBuilder: (_, index) {
                        return GameTile(
                          value: state.board[index],

                          onTap: () {
                            context.read<GameBloc>().add(MakeMove(index));
                          },
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,

                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff6366F1),

                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: () {
                      context.read<GameBloc>().add(RestartGame());
                    },

                    child: const Text(
                      "Restart Game",

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 18,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
