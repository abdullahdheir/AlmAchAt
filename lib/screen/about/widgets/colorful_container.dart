import 'package:flutter/material.dart';

import '../../../Service/util.dart';

class ColorfulContainer extends StatelessWidget {
  final Widget row;
  final Color color;
  const ColorfulContainer(this.row, this.color, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Utils.iphoneSize(
        372,
        height: false,
      ),
      height: Utils.iphoneSize(
        130,
        height: true,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          18,
        ),
        color: color,
      ),
      child: Center(
        child: row,
      ),
    );
  }
}
