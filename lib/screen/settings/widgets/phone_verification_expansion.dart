import 'package:alma_chat/screen/settings/controller/settings_controller.dart';
import 'package:alma_chat/screen/settings/widgets/title_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';
import 'country_dropdown.dart';

class PhoneVerificationExpansion extends GetView<SettingsController> {
  const PhoneVerificationExpansion({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: Utils.iphoneSize(
        390,
        height: false,
      ),
      height: Utils.iphoneSize(
        420,
        height: true,
      ),
      decoration:  const BoxDecoration(
        color: Color.fromRGBO(222, 234, 255, 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TitleBar(
            'enter phone number'.tr,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  width: 100,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
                  ),
                  child: Center(
                    child: Text('${controller.appController.user?.phone}'),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              CountryDropDown(
                controller.allCountries,
                controller.selectCountry,
                controller.countryId,
              ),
            ],
          ),
          InkWell(
            onTap: () {},
            child: TitleBar(
              'verify phone number'.tr,
            ),
          ),
          const Divider(
            color: Colors.white,
            thickness: 3,
            height: 6,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  width: 100,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(
                      10,
                    ),
                  ),
                  child: Center(
                    child: Text('${controller.appController.user?.phone}'),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                  color: const Color.fromRGBO(
                    30,
                    191,
                    46,
                    1,
                  ),
                ),
                child: Center(
                  child: FittedBox(
                    child: Text(
                      'verification code'.tr,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          TitleBar(
            'verify code'.tr,
            color: const Color.fromRGBO(
              30,
              191,
              46,
              1,
            ),
          ),
        ],
      ),
    );
  }
}
