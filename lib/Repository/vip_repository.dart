import 'package:alma_chat/Model/vip.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/data/remote_data_sources/vip_datasource.dart';
import 'package:dartz/dartz.dart';

class VipRepository {
  VipDatasource? remoteSource;
  VipRepository({this.remoteSource});

  Future<Either<List<Privilege>, Failure>> privileges() async {
    try {
      final result = await remoteSource!.privileges();
      List<Privilege> list = [];
      for (final item in result) {
        Privilege privilege = Privilege.fromJson(item);
        list.add(privilege);
      }
      return Left(list);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
