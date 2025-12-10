import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildEmojis(emojiShowing, textEditionController) {
  return Offstage(
    offstage: emojiShowing,
    child: SizedBox(
      height: Get.height / 4,
      child: EmojiPicker(
        onEmojiSelected: (category, emoji) {
          // Do something when emoji is tapped (optional)
        },
        textEditingController: textEditionController,
        // pass here the same [TextEditingController] that is connected to your input field, usually a [TextFormField]

        onBackspacePressed: () {
          // _onBackspacePressed(textEditionController);
        },
        config: const Config(
          columns: 7,
          // emojiSizeMax: 32 * (Platform.isIOS ? 1.30 : 1.0), // Issue: https://github.com/flutter/flutter/issues/28894
          verticalSpacing: 0,
          horizontalSpacing: 0,
          gridPadding: EdgeInsets.zero,
          initCategory: Category.RECENT,
          bgColor: Color(0xFFF2F2F2),
          indicatorColor: Color.fromRGBO(32, 54, 138, 1),
          iconColor: Colors.grey,
          iconColorSelected: Color.fromRGBO(32, 54, 138, 1),
          backspaceColor: Color.fromRGBO(32, 54, 138, 1),
          skinToneDialogBgColor: Colors.white,
          skinToneIndicatorColor: Colors.grey,
          enableSkinTones: true,
          // showRecentsTab: true,
          recentsLimit: 28,
          noRecents: Text(
            'No Recents',
            style: TextStyle(fontSize: 20, color: Colors.black26),
            textAlign: TextAlign.center,
          ),
          tabIndicatorAnimDuration: kTabScrollDuration,
          categoryIcons: CategoryIcons(),
          buttonMode: ButtonMode.MATERIAL,
        ),
      ),
    ),
  );
}
