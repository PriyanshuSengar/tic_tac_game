import 'package:error/bloc/auth/auth_bloc.dart';
import 'package:error/bloc/auth/auth_event.dart';
import 'package:error/bloc/game/game_bloc.dart';
import 'package:error/repositories/auth_repository.dart';
import 'package:error/screens/splash_screen.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => AuthRepository(),

      child: MultiBlocProvider(
        providers: [
          /// Authentication Bloc
          BlocProvider<AuthBloc>(
            create: (context) =>
                AuthBloc(context.read<AuthRepository>())
                  ..add(CheckAuthStatus()),
          ),

          /// Game Bloc
          BlocProvider<GameBloc>(create: (_) => GameBloc()),
        ],

        child: MaterialApp(
          debugShowCheckedModeBanner: false,

          title: 'Tic Tac Toe',

          theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),

          // We'll replace this with SplashScreen
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
