import 'package:error/bloc/auth/auth_bloc.dart';
import 'package:error/bloc/auth/auth_state.dart';
import 'package:error/screens/game_screen.dart';
import 'package:error/screens/signin_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {

        if (state is Authenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const GameScreen(),
            ),
          );
        }

        if (state is Unauthenticated || state is AuthError) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const SignInScreen(),
            ),
          );
        }
      },

      child: const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}