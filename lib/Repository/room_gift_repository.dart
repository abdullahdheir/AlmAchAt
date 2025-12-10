import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:dartz/dartz.dart';

import '../data/local_data_sources/room_gift_datasource.dart';
import '../data/remote_data_sources/room_gift_datasource.dart';

class RoomGiftRepository {
  final LocalRoomGiftDataSource localSource;
  final RoomGiftDataSource remoteSource;
  RoomGiftRepository({required this.localSource, required this.remoteSource});
  Future<Either<String?, Failure>> getGift(int id, String path) async {
    try {
      // String? gif = await localSource.getGift(id);
      // log('[REPOSITORY] gif path $gif');
      // if (gif == null) {
      String? gif = await remoteSource.downloadGift(path, id);
      //   log('downloaded gift $gif');
      // }
      return Left(gif);
    } catch (e, stacktrace) {
      log(e);
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
