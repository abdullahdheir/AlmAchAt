// import 'package:alma_chat/Service/Config/widgets.dart';
// import 'package:alma_chat/Service/Debug/print.dart';
// import 'package:alma_chat/widgets/my_elevated_btn.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
//
// import 'register/controller/register_controller.dart';
//
// class Pin extends StatelessWidget {
//   Pin({Key? key}) : super(key: key);
//   final TextEditingController textEditingController = TextEditingController();
//   final regController = Get.find<RegisterController>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Directionality(
//         textDirection: TextDirection.ltr,
//         child: SingleChildScrollView(
//           child: Container(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 20,
//             ),
//             width: MediaQuery.of(context).size.width,
//             height: MediaQuery.of(context).size.height,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage(
//                   'assets/images/pin_bg.png',
//                 ),
//                 fit: BoxFit.fill,
//               ),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Expanded(
//                   child: SizedBox(
//                     height: 60,
//                   ),
//                 ),
//                 Image.asset(
//                   "assets/images/reg_end.png",
//                 ),
//                 const SizedBox(
//                   height: 60,
//                 ),
//                 Text(
//                   "enter pin".tr,
//                   style: text_style_big,
//                 ),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 SizedBox(
//                   height: 60,
//                   width: MediaQuery.of(context).size.width,
//                   child: PinCodeTextField(
//                     inputFormatters: [
//                       FilteringTextInputFormatter.digitsOnly,
//                     ],
//                     autoFocus: true,
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     scrollPadding: const EdgeInsets.all(
//                       15,
//                     ),
//                     length: 6,
//                     obscureText: false,
//                     animationType: AnimationType.fade,
//                     pinTheme: PinTheme(
//                       disabledColor: Colors.red,
//                       inactiveFillColor: Colors.white,
//                       activeColor: Colors.black,
//                       selectedColor: Colors.blue,
//                       activeFillColor: Colors.white,
//                       selectedFillColor: Colors.white,
//                       inactiveColor: Colors.transparent,
//                       shape: PinCodeFieldShape.box,
//                       borderRadius: BorderRadius.circular(
//                         10,
//                       ),
//                       fieldHeight: MediaQuery.of(context).size.width * 0.13,
//                       fieldWidth: MediaQuery.of(context).size.width * 0.13,
//                       // activeFillColor: Colors.white,
//                     ),
//                     animationDuration: const Duration(
//                       milliseconds: 300,
//                     ),
//                     backgroundColor: Colors.transparent,
//                     enableActiveFill: true,
//                     // errorAnimationController: errorController,
//                     controller: textEditingController,
//                     onCompleted: (v) async {
//                       log("Completed");
//                       regController.confirm;
//                     },
//                     onChanged: (value) {
//                       log(value);
//                     },
//                     beforeTextPaste: (text) {
//                       log("Allowing to paste $text");
//                       //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
//                       //but you can show anything you want here, like your pop up saying wrong paste format or etc
//                       return true;
//                     },
//                     appContext: context,
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 GetBuilder<RegisterController>(
//                   init: RegisterController(),
//                   builder: (RegisterController controller) =>
//                       true
//                           ? MyElevatedButton(
//                               height: 51,
//                               width: 240,
//                               onPressed: () {
//                                 controller.signUp();
//                                 Get.offAllNamed("/congrates");
//                               },
//                               borderRadius: BorderRadius.circular(
//                                 15,
//                               ),
//                               child: Text(
//                                 'confirm pin'.tr,
//                                 style: btn_text_style,
//                               ),
//                             )
//                           : Container(),
//                 ),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 20),
//                     child: Align(
//                       alignment: Alignment.bottomCenter,
//                       child: Text(
//                         "forgot password".tr,
//                         style: text_style_small,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
