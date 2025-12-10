import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/data/remote_data_sources/base_datasource.dart';
import 'package:dio/dio.dart';

class VipDatasource extends BaseDataSource {
  @override
  Map<String, String>? headers;
  Dio dio;
  VipDatasource({required this.dio, this.headers}) : super(dio: dio);

  Future<List> privileges() async {
    final result = await get(getPrivilegesUrl);
    return result['data'];
  }
}
