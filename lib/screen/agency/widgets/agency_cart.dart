import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Model/agency.dart';
import '../../../widgets/my_image.dart';
import '../style.dart';
import 'join_button.dart';

class AgencyCart extends StatelessWidget {
  final Agency? agency;
  final bool inAgency;

  const AgencyCart({required this.agency, required this.inAgency, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        width: Utils.iphoneSize(165, height: false),
        decoration: BoxDecoration(
          gradient: cartAgencyContainerBG,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
              color: greenBorder, width: 2, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  height: Utils.iphoneSize(16, height: false),
                  width: Utils.iphoneSize(73, height: false),
                  decoration: BoxDecoration(
                    color: green,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: FittedBox(
                      child: Text(
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: authorizedAgencyText,
                          'authorized agency'.tr),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                // const Image(
                //     image: AssetImage('assets/homecats/add-agency.png')),
              ],
            ),
            Container(
              height: Utils.iphoneSize(
                94,
                height: false,
              ),
              width: Utils.iphoneSize(
                94,
                height: false,
              ),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  width: 6,
                  color: const Color.fromRGBO(
                    245,
                    245,
                    245,
                    1,
                  ),
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 5,
                    color: const Color.fromRGBO(
                      116,
                      224,
                      205,
                      1,
                    ),
                  ),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    // image: AssetImage(
                    //     'assets/images/avatars-VZBmfBVVvZAOF2zi-NyxezQ-t500x500.jpg'),
                    image: MyImage(
                      path: agency?.profile,
                      defaultPath: 'assets/homecats/default-profile-agency.gif',
                    ).myImageProvider(),
                  ),
                ),
              ),
            ),
            FittedBox(
              child: Text(
                  style: blackAgencyNameText,
                  Utils.crossLang(ar: agency?.nameAr, en: agency?.nameEn,),),
            ),
            Container(
              height: Utils.iphoneSize(20, height: false),
              width: Utils.iphoneSize(126, height: false),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: const Color.fromRGBO(245, 245, 245, 1),
                  border: Border.all(
                      width: 1, color: const Color.fromRGBO(227, 227, 227, 1,),),),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  FittedBox(
                      child: Text(
                          style: blackAgencyNameText, 'iD: ${agency?.uid}')),
                  const SizedBox(
                    width: 5,
                  ),
                  Utils.copyId(
                    text: '${agency?.uid}',
                    child: const Image(
                        image: AssetImage('assets/homecats/copy4.png')),
                  ),
                ],
              ),
            ),
            Center(
              child: SizedBox(
                height: Utils.iphoneSize(23, height: false),
                width: Utils.iphoneSize(109, height: false),
                child: Text(
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: blackAgencyNameText.copyWith(
                      fontSize: 8,
                    ),
                    Utils.crossLang(
                        ar: agency?.descriptionAr, en: agency?.descriptionEn)),
              ),
            ),
            !inAgency ? JoinButton(agencyUid: agency?.uid) : const SizedBox(),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: MyElevatedButton(
            //     onPressed: () {},
            //     height: Utils.iphoneSize(24, height: false),
            //     width: Utils.iphoneSize(127, height: false),
            //     gradient: joinAgencyButtonBG,
            //     borderRadius: BorderRadius.circular(6),
            //     boxShadow: const [
            //       BoxShadow(
            //         offset: Offset(5, 4),
            //         blurRadius: 12,
            //         color: Color.fromRGBO(103, 255, 200, 0.55),
            //       )
            //     ],
            //     child: Center(child: Text('join now'.tr)),
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
