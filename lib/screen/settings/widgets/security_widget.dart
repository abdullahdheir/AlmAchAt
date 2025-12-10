import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';

class SecurityWidget extends StatelessWidget {
  final String path;
  final String title;
  final Function? Function() onPressed;
  const SecurityWidget(this.path, this.title, this.onPressed, {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(
        6,
      ),
      child: SizedBox(
        width: Utils.iphoneSize(
          380,
          height: false,
        ),
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              path,
              height: Utils.iphoneSize(40, height: false),
              width: Utils.iphoneSize(40, height: false),
            ),
            const SizedBox(
              width: 4,
            ),
            Flexible(
              child: Text(
                title.tr,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color.fromRGBO(
                    124,
                    124,
                    124,
                    1,
                  ),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
