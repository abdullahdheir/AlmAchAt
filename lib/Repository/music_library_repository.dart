import 'package:alma_chat/Model/music.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/exceptions/exception_handler.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/request.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:alma_chat/data/remote_data_sources/music_datasource.dart';

class MusicLibraryRepository extends BaseRepository {
  final MusicDatasource remoteSource;
  MusicLibraryRepository({required this.remoteSource});
  Future<Either<Music, Failure>> upload(
      String path, Function(int count, int total) onSendProgress) async {
    final Map<String, dynamic> data = {
      'file': await MultipartFile.fromFile(path)
    };
    final response = await ApiRequest.post(
      musicUrl,
      FormData.fromMap(data),
      onSendProgress: onSendProgress,
      withAuth: true,
    );
    log(response);
    if (response == null) {
      final failure =
          Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      Music m = Music.fromJson(response.data['data']);
      return Left(m);
    }
    return Right(
        Failure(message: response.data['message'], type: FailureType.response));
  }

  Future<Either<List<Music>, Failure>> music() async {
    final response = await ApiRequest.get(musicUrl, withAuth: true);
    if (response == null) {
      final failure =
          Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.statusCode == 200) {
      List<Music> list = [];
      for (var item in response.data['data']) {
        Music m = Music.fromJson(item);
        list.add(m);
      }
      return Left(list);
    }
    return Right(
        Failure(message: response.data['message'], type: FailureType.response));
  }

  Future<Either<bool, Failure>> deleteMusic(int id) async {
    try {
      final result = await remoteSource.deleteMusic(id);
      return const Left(true);
    } catch (e, stacktrace) {
      return Right(ExceptionHandler.handle(e, stacktrace));
    }
  }
}
