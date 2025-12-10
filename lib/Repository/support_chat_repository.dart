import 'package:alma_chat/Model/support_chat_message.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/data/remote_data_sources/support_chat_datasource.dart';
import 'package:dartz/dartz.dart';

class SupportChatRepository {
  final SupportChatDatasource source;
  SupportChatRepository({required this.source});
  Future<Either<List<SupportChatMessage>, Failure>> messages(
      {int? page = 1}) async {
    try {
      final result = await source.messages(page: page);
      
      List<SupportChatMessage> list = [];
  if( result["data"].isNotEmpty){
    // print((result["data"] as List).isNotEmpty);
 for (final item in result['data']['data']) {
        SupportChatMessage message = SupportChatMessage.fromJson(item);
        list.add(message);
      }
  }
     
      return Left(list);
    } catch (e, stacktrace) {
      print(e.toString());
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
