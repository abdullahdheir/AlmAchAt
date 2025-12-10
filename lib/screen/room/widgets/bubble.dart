import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BubbleView extends StatelessWidget {
  final User? user;

  final EdgeInsets? padding;
  final Widget child;

  const BubbleView({super.key, this.user, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return hasBubble()
        ? buildBubble()
        : Container(
        
        
            padding: padding ??
                const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                colors: [
               const   Color.fromARGB(115, 60, 57, 57).withOpacity(0.5),
                const  Color.fromARGB(115, 41, 39, 39).withOpacity(0.5),
                ],
                begin: Alignment.bottomRight,
                end: Alignment.topLeft),
             
                border: Border.all(width: 1, color: Colors.white12)),
            child: child,
          );
  }

  hasBubble() {
    final check =
        user?.settings?.firstWhereOrNull((element) => element.key == 'bubble');
    return check != null ? true : false;
  }

  buildBubble() {
    final bubble =
        user?.settings?.firstWhere((element) => element.key == 'bubble');
    log(bubble);
    return SizedBox(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            image: DecorationImage(
                image: MyImage(
                  path: bubble?.value!,
                ).myImageProvider(),
                fit: BoxFit.fill)),
        child: child,
      ),
    );
  }
}
