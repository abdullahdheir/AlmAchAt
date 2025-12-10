import 'package:alma_chat/Service/storage_controller.dart';

import '../../Model/user.dart';

class LocalUserDataSource {
  final StorageController storageController;
  LocalUserDataSource({required this.storageController});

  void setToken(String token) {
    storageController.accessToken = token;
  }
   void setUser(User user) {
    storageController.user = user;
  }
  
   void setId(int id) {
    storageController.userId = id;
  }
}
