import 'package:flutter/material.dart';

class SystemMessageButton extends StatelessWidget {
  const SystemMessageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(255, 2, 51, 165),
              Color.fromARGB(255, 219, 21, 237),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 66, vertical: 10),
        child: Text(
          'GO',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
