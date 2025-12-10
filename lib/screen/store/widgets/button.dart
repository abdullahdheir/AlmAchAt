import 'package:flutter/material.dart';

class StoreButton extends StatelessWidget {
  final String text;
  final Function() onPressed;
  final bool buy;
  const StoreButton(
      {super.key,
      required this.text,
      required this.onPressed,
      required this.buy});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        // backgroundColor: buy ? Colors.green : Colors.grey,
        backgroundColor:
            buy ? Colors.green : const Color.fromRGBO(209, 55, 129, 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            10,
          ),
        ),
      ),
      child: FittedBox(
          child: Text(
        text,
        overflow: TextOverflow.ellipsis,
      ),),
    );
  }
}
