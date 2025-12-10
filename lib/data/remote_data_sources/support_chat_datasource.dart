import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/data/remote_data_sources/base_datasource.dart';

class SupportChatDatasource extends BaseDataSource {
  SupportChatDatasource({required super.dio, super.headers});
  Future<Map> messages({int? page = 1}) async {
    final result = await get('$supportChatMessagesUrl?page=$page');
    return result;
  }
}
