import 'package:flutter/material.dart';

import '../../../Service/util.dart';

class ContainerWidget extends StatelessWidget {
  final Widget child;
  const ContainerWidget(this.child, {Key? key}) : super(key: key);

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
          394,
          height: false,
        ),
        height: Utils.iphoneSize(
          64,
          height: true,
        ),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(
            234,
            234,
            234,
            1,
          ),
          borderRadius: BorderRadius.circular(
            10,
          ),
        ),
        child: child,
      ),
    );
  }
}


