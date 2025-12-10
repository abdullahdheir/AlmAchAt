
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Service/Config/widgets.dart';
import '../../../../widgets/drop_down.dart';
import '../../../../widgets/my_elevated_btn.dart';
import '../../../../widgets/my_text_field.dart';
import '../controller/register_controller.dart';

class Register extends GetView<RegisterController> {
  const Register({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: Get.width,
        height: Get.height,
        decoration: const BoxDecoration(
         color: Color(0xFF310062)
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Directionality(
            textDirection: Get.locale == const Locale('ar')
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: controller.isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal:16,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Stack(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        width: 290,
                                        height: 280,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage('assets/images/imageregister.gif'),
                                            fit: BoxFit.cover,
                                          ),
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(213.50),
                                            bottomLeft: Radius.circular(213.50),
                                            bottomRight: Radius.circular(213.50),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 290,
                                        height: 280,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(213.50),
                                            bottomLeft: Radius.circular(213.50),
                                            bottomRight: Radius.circular(213.50),),
                                          color: Color.fromRGBO(85, 7, 183, 0.6),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Positioned(
                                  right: 30,
                                  top: 60,
                                  child: Image.asset('assets/images/img_6.png',width: 150,height: 150,)),

                            ],
                          ),

                          const SizedBox(
                            height: 10,
                          ),
                       /*   FittedBox(
                            child: Text(
                              "register new host".tr,
                              style: text_style_page_title,
                            ),
                          ),*/
                          const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 1,
                                child: MyTextField(
                                  textStyle: TextStyle(
                                      color: Colors.white
                                  ),
                                  side: Colors.white,
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.name,
                                  cont: controller.firstNameController,
                                  height: 60,
                                  hint: 'first name'.tr,
                                  color: Colors.transparent,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                flex: 1,
                                child: MyTextField(
                                  textStyle: TextStyle(
                                      color: Colors.white
                                  ),
                                  side: Colors.white,
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.name,
                                  cont: controller.lastNameController,
                                  height: 60,
                                  hint: 'last name'.tr,
                                  color: Colors.transparent,

                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          MyTextField(
                            textStyle: TextStyle(
                                color: Colors.white
                            ),
                            side: Colors.white,
                            isPassword: true,
                            textInputAction: TextInputAction.next,
                            textInputType: TextInputType.visiblePassword,
                            cont: controller.passwordController,
                            height: 60,
                            hint: 'password'.tr,
                            color: Colors.transparent,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          MyTextField(
                            height: 52,
                            textStyle: TextStyle(
                                color: Colors.white
                            ),
                            side: Colors.white,
                            isPassword: true,
                            textInputAction: TextInputAction.next,
                            textInputType: TextInputType.visiblePassword,
                            cont: controller.confirmController,
                            hint: 'confirm password'.tr,
                            color: Colors.transparent,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: 52.44,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                side: BorderSide(width: 0.50, color: Color(0xFFD2B0FF)),
                                borderRadius: BorderRadius.circular(11),
                              ),
                            ),
                            child: GetBuilder(
                                builder: ((RegisterController controller) =>
                                    _countryDropDown())),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'تاريخ الميلاد',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFFD2B0FF),
                                  fontSize: 12,
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              _widgetFillColor(77.0, "اليوم"),
                              const SizedBox(
                                width: 10,
                              ),
                              _widgetFillColor(109.0, "الشهر"),
                              const SizedBox(
                                width: 10,
                              ),
                              _widgetFillColor(79.0, "السنة")
                            ],
                          )
                          ,const SizedBox(
                            height: 10,
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 3,
                                child: MyTextField(
                                  textStyle: TextStyle(
                                      color: Colors.white
                                  ),
                                  side: Colors.white,
                                  textInputAction: TextInputAction.next,
                                  textInputType: TextInputType.phone,
                                  cont: controller.phoneController,
                                  height: 60,
                                  hint: 'phone number'.tr,
                                  color: Colors.transparent,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                flex: 1,
                                child:Container(
                                  decoration: ShapeDecoration(
                                    color: Color(0xFF7E46B6),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),

                                  ),
                                  child: GetBuilder(
                                    builder: ((RegisterController controller) => _countryDropDownP()),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),

                          const SizedBox(
                            height: 10,
                          ),
                          GetBuilder<RegisterController>(
                            init: RegisterController(),
                            id: controller.gender,
                            builder: ((RegisterController controller) => Row(
                                  children: [
                                    Container(
                                      width: 100,
                                      height: 55,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(width: 0.50, color: Color(0xFFD2B0FF)),
                                          borderRadius: BorderRadius.circular(11),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'اختر الجنس',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontFamily: 'Cairo',
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 20,),
                                    Expanded(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          side: BorderSide(
                                            width: 2,
                                            color: Color(0xFF7E46B6),
                                            style: BorderStyle.solid,
                                          ),
                                          backgroundColor: controller.gender == "female"
                                          ? Color(0xFF7E46B6)
                                    : Colors.transparent,
                                          minimumSize: const Size(
                                            174,
                                            45,
                                          ),
                                          shadowColor: Colors.transparent,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(
                                                10,
                                              ),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          controller.gender = 'female';
                                          controller.update(['gender']);
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "female".tr,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Image.asset(
                                              "assets/images/female.png",
                                              width: 20,
                                              height: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          side: BorderSide(
                                            width: 2,
                                            color:Color(0xFF7E46B6),
                                            style: BorderStyle.solid,
                                          ),
                                          backgroundColor: controller.gender == "male"
                                              ? Color(0xFF7E46B6)
                                              : Colors.transparent,
                                          minimumSize: const Size(
                                            174,
                                            45,
                                          ),
                                          shadowColor: Colors.transparent,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(
                                                10,
                                              ),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          controller.gender = 'male';
                                          controller.update(['gender']);
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "male".tr,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Image.asset(
                                              "assets/images/male.png",
                                              width: 20,
                                              height: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          GetBuilder<RegisterController>(
                            init: RegisterController(),
                            id: controller.agreed,
                            builder: ((RegisterController controller) {
                              return Column(
                                children: [
                                  InkWell(
                                    onTap: () {},
                                    child: Row(
                                      children: [
                                        Theme(
                                          data: ThemeData(
                                              primaryColor: Colors.white,
                                              unselectedWidgetColor:
                                                  Colors.white),
                                          child: Checkbox(
                                              value: controller.agreed,
                                              onChanged: (val) {
                                                controller.agreed = val!;
                                              }),
                                        ),
                                        Expanded(
                                          child: Text(
                                              textDirection: Get.locale ==
                                                      const Locale('ar')
                                                  ? TextDirection.rtl
                                                  : TextDirection.ltr,
                                              //textAlign: TextAlign.right,
                                              maxLines: 2,
                                              softWrap: true,
                                              overflow: TextOverflow.ellipsis,
                                              "register validation".tr,
                                              style: text_style_vsmall),
                                        ),
                                      ],
                                    ),
                                  ),
                                  controller.agreed
                                      ? MyElevatedButton(
                                    color: Color(0xFFC9299C),
                                          height: 51,
                                          width: 240,
                                          onPressed: () {
                                            controller.signUp();
                                          },
                                          borderRadius:
                                              BorderRadius.circular(11),
                                          child: Text(
                                            'continue'.tr,
                                            style: btn_text_style,
                                          ),
                                        )
                                      : Container(),
                                ],
                              );
                            }),
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 6,
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
      // ),
    );
  }

  _countryDropDown() {
    List<DropdownMenuItem<String>> items = controller.countries
        .map((element) => DropdownMenuItem(
            value: element!.id!.toString(),
            child: Row(
              children: [
                Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: NetworkImage(element.flag!))),
                ),
                const SizedBox(
                  width: 5,
                ),
                Get.locale == const Locale('ar')
                    ? Text(element.nameAr!)
                    : Text(element.nameEn!)
              ],
            )))
        .toList();
    return DropDownList(
      dropdownColor:  Color(0xFF7E46B6),
      colorText: Colors.white,
      color: Colors.transparent,
      items: items,
      onChanged: ((value) {
        controller.selectCountry(value);
      }),
      hint: 'country'.tr,
      value: controller.countryId.toString(),

    );
  }

  Widget _widgetFillColor(width,text){
    return Container(
      width: width,
      height: 43,
      decoration: ShapeDecoration(
        color: Color(0xFF7E46B6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7),
        ),

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w400,
            ),),
      PopupMenuButton<String>(
        icon: Icon(
          Icons.arrow_drop_down,
          color: Colors.white,
        ),
        onSelected: (String value) {
         //
        },
        itemBuilder: (BuildContext context) {
          return <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: 'يناير',
              child: Text('يناير'),
            ),
            PopupMenuItem<String>(
              value: 'فبراير',
              child: Text('فبراير'),
            ),
            PopupMenuItem<String>(
              value: 'مارس',
              child: Text('مارس'),
            ),
            PopupMenuItem<String>(
              value: 'مارس',
              child: Text('مارس'),
            ),
            PopupMenuItem<String>(
              value: 'مارس',
              child: Text('مارس'),
            ),
            PopupMenuItem<String>(
              value: 'مارس',
              child: Text('مارس'),
            ),
          ];
        },)
        ],
      ),
    );
  }
  _countryDropDownP() {
    List<DropdownMenuItem<String>> items = controller.countries
        .map(
          (element) => DropdownMenuItem(
        value: element!.id!.toString(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 20,
              width: 20,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(element.flag!),
                ),
              ),
            ),
            const SizedBox(
              width: 2,
            ),
            Text(
              element.phoneCode.toString(),
              textScaleFactor: 0.8,
            ),
          ],
        ),
      ),
    )
        .toList();
    return Center(
      child: items.isNotEmpty
          ? DropdownButton(
        dropdownColor: Color(0xFF7E46B6),
        style: TextStyle(color: Colors.white),
        underline: SizedBox(),
        items: items,
        onChanged: ((value) {
          controller.selectCountry(value);
        }),
        menuMaxHeight: 225,
        hint:Text( 'country'.tr),
        value: controller.countryId.toString(),
      )
          : const SizedBox(),
    );
  }
}

