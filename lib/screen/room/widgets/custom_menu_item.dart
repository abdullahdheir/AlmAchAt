import 'package:flutter/material.dart';

class CustomMenuItem<T> extends PopupMenuEntry<T> {
  final Widget child;
  final Widget image;
  final VoidCallback? onTap;

  const CustomMenuItem(
      {super.key,
      required this.onTap,
      required this.child,
      required this.image});

  @override
  State<StatefulWidget> createState() => _CustomMenuItemState();

  @override
  double get height => kMinInteractiveDimension;

  @override
  bool represents(T? value) => false;
}

class _CustomMenuItemState extends State<CustomMenuItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          margin: const EdgeInsets.symmetric(vertical: 3),
          decoration: BoxDecoration(
              color: const Color(0xffD9D9D9),
              borderRadius: BorderRadius.circular(22)),
          child: Row(
            children: [
              widget.image,
              const SizedBox(
                width: 5,
              ),
              widget.child,
            ],
          )),
    );
  }
}
