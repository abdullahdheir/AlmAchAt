import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ModalScrollButton extends StatelessWidget {
  const ModalScrollButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 10,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100), color: Colors.white38),
    );
  }
}
