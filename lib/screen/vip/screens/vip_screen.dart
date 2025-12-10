import 'package:alma_chat/Model/vip.dart';
import 'package:alma_chat/Service/Config/theme.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/vip_controller.dart';
import '../style.dart';
import '../widgets/vip_cart_details.dart';

class VipScreen extends GetView<VipsController> {
  const VipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: const Color.fromRGBO(47, 47, 47, 0.3),
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height / 2.4,
                child: Stack(
                  children: [
                    SizedBox(
                      height: Utils.iphoneSize(250, height: true),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: const DecorationImage(
                                fit: BoxFit.cover,
                                opacity: 0.8,
                                image: AssetImage(
                                    'assets/images/3dof-background.png'),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Container(
                              height: Utils.iphoneSize(100, height: true),
                              width: Utils.iphoneSize(262, height: false),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(22),
                                image: const DecorationImage(
                                  image: AssetImage(
                                      'assets/images/vip-screen-main.gif'),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: VipCartDetails(
                        user: controller.user.value,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Container(
                  height: Utils.iphoneSize(42, height: true),
                  width: Utils.iphoneSize(362, height: false),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    gradient: cardVipDetails,
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.25),
                        offset: Offset(4, 7),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(style: categoriesName, 'vip privileges'.tr),
                  ),
                ),
              ),
              controller.loading
                  ? const Center(
                      child: CircularProgressIndicator(
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white)),
                    )
                  : privileges(context)
            ],
          ),
        ),
      ),
    );
  }

  privileges(BuildContext context) {
    return controller.privileges.isEmpty
        ? Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Center(
              child: Text(
                'No Privileges list'.tr,
                style: const TextStyle(fontSize: 17, color: Colors.white),
              ),
            ),
          )
        : GridView.builder(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.3,
            ),
            itemBuilder: (context, index) {
              final item = controller.privileges[index];
              return GestureDetector(
                onTap: () {
                  showDetailsDialog(item);
                },
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                            image: item.image != null
                                ? DecorationImage(
                                    image: NetworkImage(item.image!),
                                    fit: BoxFit.fill)
                                : const DecorationImage(
                                    image: AssetImage(
                                        'assets/images/vip-image.png'),
                                    fit: BoxFit.fill)),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            '${item.nameAr}',
                            style: const TextStyle(color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
            itemCount: controller.privileges.length,
          );
  }

  showDetailsDialog(Privilege privilege) {
    return Get.dialog(Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), color: goldColor),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // privilege title
            Container(
              width: Get.width,
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                  color: Colors.black, borderRadius: BorderRadius.circular(10)),
              child: Center(
                  child: Get.locale == const Locale('ar')
                      ? Text('${privilege.nameAr}',
                          style: const TextStyle(color: Colors.white))
                      : Text('${privilege.nameEn}',
                          style: const TextStyle(color: Colors.white))),
            ),

            // privilege image
            Container(
              width: 150,
              height: 150,
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: privilege.image != null
                      ? DecorationImage(
                          image: NetworkImage(privilege.image!),
                          fit: BoxFit.fill)
                      : const DecorationImage(
                          image: AssetImage('assets/images/vip-image.png'),
                          fit: BoxFit.fill)),
            ),
            // privilege description
            Text(Get.locale == const Locale('ar')
                ? '${privilege.descriptionAr}'
                : '${privilege.descriptionEn}')
          ],
        ),
      ),
    ));
  }
}
