import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/data/remote_data_sources/base_datasource.dart';

class MusicDatasource extends BaseDataSource {
  MusicDatasource({required super.dio});
  Future<bool> deleteMusic(int id) async {
    await delete('$musicUrl/$id');
    return true;
  }
}
