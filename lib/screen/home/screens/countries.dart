import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/screen/home/screens/party/controller/party_controller.dart';
import 'package:alma_chat/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Service/util.dart';

class Countries extends GetView<PartyController> {
  const Countries({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20.0,
      ),
      child: Obx(() => Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              Align(
                alignment: Get.locale == const Locale('ar')
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    //horizontal: 20,
                    vertical: 10,
                  ),
                  child: Text(
                    "choose country".tr,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              TextField(
                controller: controller.searchController,
                textAlign: Get.locale == const Locale('ar')
                    ? TextAlign.right
                    : TextAlign.left,
                onChanged: (value) {
                  if (controller.searchController.text.isNotEmpty) {
                    controller.getSearchedCountries();
                  } else {
                    controller.countries.value =
                        controller.appController.allCountries;
                  }
                },
                decoration: InputDecoration(
                  hintText: 'search by country name'.tr,
                  hintStyle: const TextStyle(
                    color: Color(
                      0Xff7b7b7b,
                    ),
                  ),
                  filled: true,
                  fillColor: const Color(
                    0Xffeaeaea,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(
                      right: 8.0,
                    ),
                    child: Image.asset(
                      'assets/images/Search_duotone.png',
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(
                        0Xffeaeaea,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(
                      11.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(
                        0Xffeaeaea,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(
                      10.0,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(
                        0Xffeaeaea,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(
                      10.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(
                        0Xffeaeaea,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(
                      10.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    11,
                  ),
                  color: const Color(
                    0Xffeaeaea,
                  ).withOpacity(
                    0.4,
                  ),
                ),
                height: MediaQuery.of(context).size.height - 345,
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0.0),
                    child: GridView.builder(
                      itemCount: controller.countries.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            controller.selectedCountryId.value =
                                controller.countries[index]!.id!;
                            controller.selectedCountry();
                            Utils.openLoadingDialog();
                            controller.fetchCountryRooms().then((value) {
                              controller.homeController.selectedTab.value = 3;
                              controller.countries.value =
                                  controller.appController.allCountries;
                              controller.searchController.text = '';
                              Get.back();
                            });
                          },
                          child: SizedBox(
                            height: MediaQuery.of(context).size.height * 0.4,
                            width: MediaQuery.of(context).size.width * 0.25,
                            // color: Colors.red,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  // color: Colors.green,
                                  width:
                                      MediaQuery.of(context).size.width * 0.19,
                                  height:
                                      MediaQuery.of(context).size.width * 0.19,
                                  // child: CircleAvatar(
                                  //   backgroundImage: MyImage(
                                  //     path: controller.countries[index]?.flag ??
                                  //         " ",
                                  //   ).myImageProvider(),
                                  // ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          scale: 0.5,
                                          fit: BoxFit.fill,
                                          image: MyImage(
                                            path: controller
                                                    .countries[index]?.flag ??
                                                " ",
                                          ).myImageProvider(),
                                        )),
                                  ),
                                ),
                                // const SizedBox(
                                //   height: 8,
                                // ),
                                FittedBox(
                                  child: Get.locale == const Locale('ar')
                                      ? Text(
                                          controller.countries[index]?.nameAr ??
                                              " ",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      : Text(
                                          controller.countries[index]?.nameEn ??
                                              " ",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 1,
                        crossAxisSpacing: 7,
                        mainAxisSpacing: 5,
                      ),
                    )),
              ),
            ],
          )),
    );
  }
}
