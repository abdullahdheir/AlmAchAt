import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/data/remote_data_sources/payment_datasource.dart';
import 'package:dartz/dartz.dart';

class PaymentRepository {
  final PaymentDataSource source;
  PaymentRepository({required this.source});

  Future<Either<bool, Failure>> create(String amount, String purchaseId) async {
    try {
      await source.create(amount, purchaseId);
      return const Left(true);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
