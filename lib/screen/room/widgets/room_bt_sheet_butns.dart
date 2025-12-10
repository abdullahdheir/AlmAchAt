import 'package:alma_chat/Model/user.dart';
import 'package:flutter/material.dart';

import '../controller/room_chat_controller.dart';
import 'modal_top_scrollbtn.dart';

class ButtonsView extends StatelessWidget {
  final User? user;
  final List<Widget> childs;
  final RoomChatController? roomChatController;
  const ButtonsView({super.key, this.user, required this.childs, this.roomChatController});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.transparent, border: Border.all(width: 1, color: Colors.white12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ModalScrollButton(),
          const SizedBox(height: 20,),
          GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 110,
                  childAspectRatio: 1,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 10,
                mainAxisExtent: 100
              ),
              itemCount: childs.length,
              itemBuilder: (BuildContext ctx, index) {
                return childs[index];
              }),
          const Divider()
        ],
      ),
    );
  }
}
