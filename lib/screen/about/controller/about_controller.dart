import 'package:get/get.dart';

import '../../../Model/about.dart';
import '../../../Repository/auth_repository.dart';
import '../../../Service/Debug/print.dart';
import '../../../Service/util.dart';

class AboutController extends GetxController {
  final AuthRepository authRepository;
  AboutController(this.authRepository);

  RxBool isLoading = RxBool(true);
  List<About?> aboutList = [];
  About? about;
  // getAbout() async {
  //   Utils.openLoadingDialog();
  //   final result = await authRepository.getAbout();
  //   log(result);
  //   result.fold((l) {
  //     Get.back();
  //     Utils.openSnackBar(title: 'all about'.tr);
  //   }, (r) {
  //     Get.back();
  //     Utils.openSnackBar(title: 'error getting about'.tr, message: r.message!);
  //   });
  // }

  _getSetting() async {
    isLoading.value = true;
    final data = await authRepository.getAbout();
 
    data.fold((l) {
     
      aboutList = l;
      _getAbout();
    }, (r) {
   
    });
    isLoading.value = false;
  }

  _getAbout() {
    about = aboutList.firstWhereOrNull((e) => e!.key == 'TS_Privacy');
  }

  @override
  void onInit() {
    print("object");
    _getSetting();
    super.onInit();
  }
}
