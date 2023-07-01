import 'package:alma_chat/Service/storage_controller.dart';

class LocalUserDataSource {
  final StorageController storageController;
  LocalUserDataSource({required this.storageController});

  void setToken(String token) {
    storageController.accessToken = token;
  }
   void setId(int id) {
    storageController.userId = id;
  }
}
