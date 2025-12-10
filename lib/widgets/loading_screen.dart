import 'package:alma_chat/Service/Config/theme.dart';
import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  final String message;
  final Color? messageColor;
  final Color? backGroundColor;

  const LoadingScreen(
      {Key? key,
      required this.message,
      this.messageColor,
      this.backGroundColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        color: backGroundColor ??
            Colors.black.withOpacity(
              .75,
            ),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: pink),
            const SizedBox(width: 15),
            Text(
              message,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: messageColor ?? Colors.white),
            )
          ],
        ),
      ),
    );
  }
}
