import 'package:flutter/material.dart';

import '../style.dart';

class IdNumber extends StatelessWidget {
  final Color color;
    final String label;
    final String labelen;
  const IdNumber({required this.color,required this.label,required this.labelen, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(style: agencyNumberText.copyWith(color: color),label ),
            const SizedBox(
              height: 5,
            ),
            Text(
                style: agencyNumberText.copyWith(color: color, fontSize: 10),
               labelen),
          ],
        ),
        VerticalDivider(
          color: color,
          thickness: 1.2,
          indent: 5,
          endIndent: 5,
        ),
      ],
    );
  }
}
