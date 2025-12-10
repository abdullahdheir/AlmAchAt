import 'package:flutter/material.dart';

import '../../../Service/util.dart';
class TitleBar extends StatelessWidget{
  final String title;
  final Color? color;
  const TitleBar(this.title,{this.color,Key? key}):super(key:key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 8.0,
        right: 8,
        top: 8,
      ),
      child: Container(
        width: Utils.iphoneSize(
          352,
          height: false,
        ),
        height: Utils.iphoneSize(
          47,
          height: true,
        ),
        decoration: BoxDecoration(
          color: color ??
              const Color.fromRGBO(
                85,
                149,
                255,
                1,
              ),
          borderRadius: BorderRadius.circular(
            10,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

}