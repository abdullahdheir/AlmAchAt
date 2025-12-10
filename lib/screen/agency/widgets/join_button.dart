import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/widgets/my_elevated_btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/agency_controller.dart';
import '../style.dart';

class JoinButton extends GetView<AgencyController> {
  final int? agencyUid ;
  const JoinButton({this.agencyUid,super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: MyElevatedButton(
        onPressed: () {
          controller.sendRequestJoinToAgency(agencyUid: agencyUid!);
        },
        height: Utils.iphoneSize(24, height: false),
        width: Utils.iphoneSize(127, height: false),
        gradient: joinAgencyButtonBG,
        borderRadius: BorderRadius.circular(6),
        boxShadow: const [
          BoxShadow(
            offset: Offset(5, 4),
            blurRadius: 12,
            color: Color.fromRGBO(103, 255, 200, 0.55),
          )
        ],
        child: Center(child: Text('join now'.tr)),
      ),
    );
  }
}
