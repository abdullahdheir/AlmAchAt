import 'package:flutter/material.dart';

import '../../../Service/Config/theme.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
          alignment: Alignment.center,
          height: 100,
          width: 100,
          child: CircularProgressIndicator(
            color: pink,
          ));
     
  }
}