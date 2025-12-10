import 'package:alma_chat/Service/Debug/print.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../widgets/no_internet_connection.dart';

class NetworkStatusService extends GetxService {
  NetworkStatusService() {
    InternetConnectionChecker()
        .onStatusChange
        .listen((InternetConnectionStatus status) {
      switch (status) {
        case InternetConnectionStatus.connected:
          log('internet restored');
          // connectionStatus.value = 1;
          // connectionStatus.refresh();
          break;
        case InternetConnectionStatus.disconnected:
          log('internet lost');
          Get.dialog(barrierDismissible: false, internetNotAvailable());
          break;
      }
    });
  }
}

// DataConnectionChecker().onStatusChange.listen(
//       (status) async {
//     _getNetworkStatus(status);
//   },
// );

//
// void _getNetworkStatus(DataConnectionStatus status) {
//   if (status == DataConnectionStatus.connected) {
//     _validateSession(); //after internet connected it will redirect to home page
//   } else {
//     Get.dialog(NetworkErrorItem(), useSafeArea: false); // If internet loss then it will show the NetworkErrorItem widget
//   }
// }

// void _validateSession() {
//   Get.offNamedUntil(AppRoutes.home, (_) => false); //Here redirecting to home page
// }
