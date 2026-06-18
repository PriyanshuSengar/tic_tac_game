import 'package:error/bloc/auth/auth_bloc.dart';
import 'package:error/bloc/auth/auth_event.dart';
import 'package:error/bloc/auth/auth_state.dart';
import 'package:error/screens/game_screen.dart';
import 'package:error/screens/signin_screen.dart';

import 'package:error/widgets/custom_button.dart';
import 'package:error/widgets/custom_textfeild.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff4A00E0), Color(0xff8E2DE2)],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,
          ),
        ),

        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is Authenticated) {
              Navigator.pushReplacement(
                context,

                MaterialPageRoute(builder: (_) => const GameScreen()),
              );
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },

          builder: (context, state) {
            return Center(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),

                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.15),

                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Column(
                    children: [
                      const Icon(
                        Icons.person_add,

                        size: 70,

                        color: Colors.white,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "Create Account",

                        style: TextStyle(
                          fontSize: 30,

                          color: Colors.white,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Join Tic Tac Toe",

                        style: TextStyle(color: Colors.white70),
                      ),

                      const SizedBox(height: 35),

                      CustomTextField(
                        controller: emailController,

                        hint: "Email",
                      ),

                      const SizedBox(height: 20),

                      CustomTextField(
                        controller: passwordController,

                        hint: "Password",

                        obscureText: true,
                      ),

                      const SizedBox(height: 30),

                      CustomButton(
                        text: "Sign Up",

                        loading: state is AuthLoading,

                        onPressed: () {
                          context.read<AuthBloc>().add(
                            SignUpRequested(
                              email: emailController.text,

                              password: passwordController.text,
                            ),
                          );
                        },
                      ),
                      Row(
                        children: [
                          Text("Already have an account then ?"),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignInScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Signin",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
