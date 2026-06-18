import 'package:flutter/material.dart';

class GameTile extends StatelessWidget {
  final String value;
  final VoidCallback onTap;

  const GameTile({
    super.key,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black,
            width: 2,
          ),
        ),

        child: Center(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: value == 'X'
                  ? Colors.blue
                  : Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}