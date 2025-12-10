import 'dart:async';
import 'dart:developer';

import 'package:alma_chat/Service/util.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:get/get.dart';
import '../../Model/room.dart';
import '../../Repository/room_repo.dart';
import '../../screen/home/screens/party/controller/party_controller.dart';

class DeepLinkListener extends GetxController {
  StreamSubscription<Map>? streamSubscription;
  RxString controllerData = "".obs;
  RxString controllerInitSession = "".obs;

  BranchContentMetaData metadata = BranchContentMetaData();
  BranchUniversalObject? buo;
  BranchLinkProperties lp = BranchLinkProperties();
  BranchEvent? eventStandard;
  BranchEvent? eventCustom;
  Rx<Room?> searchedRoom = Room().obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    // searchController = Get.put(SearchController());
    await listenDynamicLinks();

    // initDeepLinkData();
  }

  Future<void> listenDynamicLinks() async {
    streamSubscription = FlutterBranchSdk.initSession().listen((data) async {
      log('listenDynamicLinks - DeepLink Data: $data');
      controllerData.value = (data.toString());
      if (data.containsKey('+clicked_branch_link') &&
          data['+clicked_branch_link'] == true) {
        log('------------------------------------Link clicked----------------------------------------------');
        String roomName = data['name'];
        String roomUid = data['uid'];
        int? key = int.tryParse(data['key']);
        log('room name: $roomName');
        log('room uid: $roomUid');
        // print('Custom image: ${data['image']}');
        log('route key: ${data['key']}');
        log("data['key'] == 1:${key == 1}");
        if (key == 1) {
          log("Navigator.push: ");
          await searchRoomById(roomUid.toString());
          await Get.find<PartyController>()
              .joinToRoom(room: searchedRoom.value);
        } else {
          Utils.openSnackBar(
            title: 'error while going to room',
          );
        }
      }
    }, onError: (error) {
      log('Init Session error: ${error.toString()}');
    });
  }

  searchRoomById(String uid) async {
    final result = await RoomRepository().searchRoomByUid(uid);
    result.fold((l) {
      searchedRoom.value = l!;
    }, (r) {
      log('no room found ${r.message}');
    });
  }

// void initDeepLinkData() {
//   metadata = BranchContentMetaData()
//     ..addCustomMetadata('custom_string', 'abc')
//     ..addCustomMetadata('custom_number', 12345)
//     ..addCustomMetadata('custom_bool', true)
//     ..addCustomMetadata('custom_list_number', [1, 2, 3, 4, 5])
//     ..addCustomMetadata('custom_list_string', ['a', 'b', 'c'])
//     //--optional Custom Metadata
//     ..contentSchema = BranchContentSchema.COMMERCE_PRODUCT
//     ..price = 50.99
//     ..currencyType = BranchCurrencyType.BRL
//     ..quantity = 50
//     ..sku = 'sku'
//     ..productName = 'productName'
//     ..productBrand = 'productBrand'
//     ..productCategory = BranchProductCategory.ELECTRONICS
//     ..productVariant = 'productVariant'
//     ..condition = BranchCondition.NEW
//     ..rating = 100
//     ..ratingAverage = 50
//     ..ratingMax = 100
//     ..ratingCount = 2
//     ..setAddress(
//         street: 'street',
//         city: 'city',
//         region: 'ES',
//         country: 'Brazil',
//         postalCode: '99999-987')
//     ..setLocation(31.4521685, -114.7352207);
//
//   buo = BranchUniversalObject(
//       canonicalIdentifier: 'flutter/branch',
//       //parameter canonicalUrl
//       //If your content lives both on the web and in the app, make sure you set its canonical URL
//       // (i.e. the URL of this piece of content on the web) when building any BUO.
//       // By doing so, we’ll attribute clicks on the links that you generate back to their original web page,
//       // even if the user goes to the app instead of your website! This will help your SEO efforts.
//       canonicalUrl: 'https://flutter.dev',
//       title: 'Flutter Branch Plugin',
//       // imageUrl: "",
//       contentDescription: 'Flutter Branch Description',
//       contentMetadata: BranchContentMetaData()
//         ..addCustomMetadata('custom_string', 'abc')
//         ..addCustomMetadata('custom_number', 12345)
//         ..addCustomMetadata('custom_bool', true)
//         ..addCustomMetadata('custom_list_number', [1, 2, 3, 4, 5])
//         ..addCustomMetadata('custom_list_string', ['a', 'b', 'c']),
//
//       //contentMetadata: metadata,
//       // keywords: ['Plugin', 'Branch', 'Flutter'],
//       publiclyIndex: true,
//       locallyIndex: true,
//       expirationDateInMilliSec: DateTime.now()
//           .add(const Duration(days: 365))
//           .millisecondsSinceEpoch);
//
//   lp = BranchLinkProperties(
//     channel: 'facebook',
//     feature: 'sharing',
//     //parameter alias
//     //Instead of our standard encoded short url, you can specify the vanity alias.
//     // For example, instead of a random string of characters/integers, you can set the vanity alias as *.app.link/devonaustin.
//     // Aliases are enforced to be unique** and immutable per domain, and per link - they cannot be reused unless deleted.
//     //alias: 'https://branch.io' //define link url,
//     stage: 'new share',
//     campaign: 'campaign',
//     // tags: ['one', 'two', 'three']
//   )..addControlParam('\$uri_redirect_mode', '1');
//   // ..addControlParam('referring_user_id', 'user_id');
//
//   eventStandard = BranchEvent.standardEvent(BranchStandardEvent.ADD_TO_CART)
//     //--optional Event data
//     ..transactionID = '12344555'
//     ..currency = BranchCurrencyType.BRL
//     ..revenue = 1.5
//     ..shipping = 10.2
//     ..tax = 12.3
//     ..coupon = 'test_coupon'
//     ..affiliation = 'test_affiliation'
//     ..eventDescription = 'Event_description'
//     ..searchQuery = 'item 123'
//     ..adType = BranchEventAdType.BANNER
//     ..addCustomData(
//         'Custom_Event_Property_Key1', 'Custom_Event_Property_val1')
//     ..addCustomData(
//         'Custom_Event_Property_Key2', 'Custom_Event_Property_val2');
//
//   eventCustom = BranchEvent.customEvent('Custom_event')
//     ..addCustomData(
//         'Custom_Event_Property_Key1', 'Custom_Event_Property_val1')
//     ..addCustomData(
//         'Custom_Event_Property_Key2', 'Custom_Event_Property_val2');
// }

// void shareWithLPLinkMetadata() async {
//   /// Create a BranchShareLink instance with a BranchUniversalObject and LinkProperties.
//   /// Set the BranchShareLink's LPLinkMetadata by using the addLPLinkMetadata() function.
//   ///Present the BranchShareLink's Share Sheet.
//
//   ///Load icon from Assets
//   final iconData = (await rootBundle.load('assets/homecats/logo.png'))
//       .buffer
//       .asUint8List();
//
//   /*
//   ///Load icon from Web
//   final iconData =
//       (await NetworkAssetBundle(Uri.parse(imageURL)).load(imageURL))
//           .buffer
//           .asUint8List();
//   */
//
//   /* if (Platform.isIOS) {
//     FlutterBranchSdk.shareWithLPLinkMetadata(
//         buo: buo!,
//         linkProperties: lp,
//         title: "Share With LPLinkMetadata",
//         icon: iconData);
//   } else {
//     showSnackBar(
//         message: 'shareWithLPLinkMetadata() available only in iOS devices');
//     return;
//   }*/
// }
}
