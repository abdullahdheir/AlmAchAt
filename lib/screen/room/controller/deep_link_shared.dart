import 'dart:async';

import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../../Model/room.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';

class DeepLinkShared extends GetxController {
  BranchContentMetaData metadata = BranchContentMetaData();

  BranchUniversalObject? buo;

  BranchLinkProperties lp = BranchLinkProperties();

  BranchEvent? eventStandard;

  BranchEvent? eventCustom;

  StreamSubscription<Map>? streamSubscription;
  Rx<Room> room = Room().obs;
  RxString controllerData = "".obs;
  RxString controllerInitSession = "".obs;

  RoomChatController chatController = Get.find<RoomChatController>();

  @override
  void onInit() {
    super.onInit();
    room.value = chatController.room.value!;
    FlutterBranchSdk.setIdentity('branch_room_test');

    //requestATTTracking();
  }

  Future<String?> generateDeepLink() async {
    BranchResponse response = await FlutterBranchSdk.getShortUrl(
        buo: BranchUniversalObject(
            canonicalIdentifier: 'flutter/branch',
            title: 'room in alma chat app'.tr,
            contentDescription:
                '${'join now to'.tr} ${room.value.name} ${'room in alma chat app'.tr}',
            contentMetadata: BranchContentMetaData()
              ..addCustomMetadata('name', room.value.name)
              ..addCustomMetadata('uid', room.value.uID)
              ..addCustomMetadata('key', 1),

            // ..addCustomMetadata('image', room.value.image ?? '')
            // ..addCustomMetadata('id', room.value.id),
            // contentMetadata: metadata,
            // keywords: ['Plugin', 'Branch', 'Flutter'],
            publiclyIndex: true,
            locallyIndex: true,
            expirationDateInMilliSec: DateTime.now()
                .add(const Duration(days: 100))
                .millisecondsSinceEpoch),
        linkProperties: BranchLinkProperties(
          channel: 'facebook',
          feature: 'sharing',
          stage: 'new share',
          campaign: 'campaign',
        )
          // tags: ['one', 'two', 'three'])
          ..addControlParam('\$uri_redirect_mode', '1')
        // ..addControlParam('referring_user_id', 'user_id'),
        );

    if (response.success) {
      //  showSnackBar(message: 'showShareSheet Success', duration: 5);
      return response.result;
    } else {
      log(response.result);
      return null;
    }
  }

  String encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  Future<void> launchSMSUrl({required String sharedLink}) async {
    final Uri smsLaunchUri = Uri(
      scheme: 'sms',
      // scheme: 'http://messenger.me/',
      // path: '0118 999 881 999 119 7253',
      // userInfo: 'Example Subject & Symbols are allowed!',
      // queryParameters: <String, String>{
      //   'body': Uri.encodeComponent('http:'),
      //   'body':'hello%20there',
      // },
      query: encodeQueryParameters(
        <String, String>{'body': 'Hey this is message body: $sharedLink'},
      ),
    );
    try {
      if (await canLaunchUrlString(smsLaunchUri.toString())) {
        await launchUrlString(smsLaunchUri.toString());
      }
    } catch (e) {
      Utils.openSnackBar(title: "sms app not found".tr);
    }
  }

  whatsappShare({required String sharedLink}) async {
    var whatsappURlAndroid =
        "whatsapp://send?text=Hey buddy, try this super cool new app!\n $sharedLink";
    var whatsappUrlIos =
        "https://wa.me/?text=Hey buddy, try this super cool new app! \n $sharedLink";
    if (Utils.platformIOS) {
      // for iOS phone only
      if (await canLaunchUrlString(whatsappUrlIos)) {
        await launchUrlString(
          whatsappUrlIos,
        );
      } else {
        Utils.openSnackBar(title: "whatsapp not installed");
      }
    } else {
      // android , web
      if (await canLaunchUrlString(whatsappURlAndroid)) {
        await launchUrlString(whatsappURlAndroid);
      } else {
        Utils.openSnackBar(title: "whatsapp not installed");
      }
    }
  }
// static const imageURL =
//     'https://raw.githubusercontent.com/RodrigoSMarques/flutter_branch_sdk/master/assets/branch_logo_qrcode.jpeg';
//
// // void generateLink(BuildContext context, BranchUniversalObject buo,
// //     BranchLinkProperties lp) async {
// //   BranchResponse response =
// //       await FlutterBranchSdk.getShortUrl(buo: buo, linkProperties: lp);
// //   if (response.success) {
// //     showGeneratedLink(context, response.result);
// //   } else {
// //     /*  showSnackBar(
// //         message: 'Error : ${response.errorCode} - ${response.errorMessage}');*/
// //   }
// // }

// void showGeneratedLink(BuildContext context, String url) async {
//   showModalBottomSheet(
//       isDismissible: true,
//       isScrollControlled: true,
//       context: context,
//       builder: (_) {
//         return Container(
//           padding: const EdgeInsets.all(12),
//           height: 150,
//           child: Column(
//             children: <Widget>[
//               const Center(
//                   child: Text(
//                 'Link created',
//                 style: TextStyle(
//                     color: Colors.blue, fontWeight: FontWeight.bold),
//               )),
//               const SizedBox(
//                 height: 10,
//               ),
//               Text(url),
//               const SizedBox(
//                 height: 10,
//               ),
//               IntrinsicWidth(
//                 stepWidth: 300,
//                 child: ElevatedButton(
//                     onPressed: () async {
//                       await Clipboard.setData(ClipboardData(text: url));
//                       Navigator.pop(context);
//                     },
//                     child: const Center(child: Text('Copy link'))),
//               ),
//             ],
//           ),
//         );
//       });
// }
}
