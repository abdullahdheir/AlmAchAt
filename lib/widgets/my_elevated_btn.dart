import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  final BorderRadiusGeometry? borderRadius;
  final double? width;
  final double? height;
  final VoidCallback? onPressed;
  final Widget child;
  final Color? color;
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;
  final BoxBorder? border;
  const MyElevatedButton({
    Key? key,
    required this.onPressed,
    required this.child,
    this.borderRadius,
    this.width,
    this.height = 20.0,
    this.color,
    this.boxShadow,
    this.border,
    this.gradient = const LinearGradient(
        colors: [
          Color.fromRGBO(32, 54, 138, 1),
          Color.fromRGBO(221, 50, 173, 1),
        ],
        begin: FractionalOffset(0.0, 1.0),
        end: FractionalOffset(0.0, 0.0),
        stops: [0.0, 2.0],
        tileMode: TileMode.clamp),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final borderRadius = this.borderRadius ?? BorderRadius.circular(0);
    return Container(
      width: width,
      child: FilledButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
        ),
        child: child,
      ),
    );
  }
}
