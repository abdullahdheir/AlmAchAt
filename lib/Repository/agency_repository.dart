import 'package:alma_chat/Model/agency.dart';
import 'package:alma_chat/Model/host.dart';
import 'package:alma_chat/Model/invite.dart';
import 'package:alma_chat/Model/request.dart';
import 'package:alma_chat/Model/user.dart';
import 'package:alma_chat/Repository/base_repository.dart';
import 'package:alma_chat/Service/faileur.dart';
import 'package:alma_chat/Service/response_reader.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../Model/host-participation.dart';
import '../Service/Config/urls.dart';
import '../Service/request.dart';

class AgencyRepository extends BaseRepository {
  Future<Either<List<Agency?>, Failure>> getListOfAgencies() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getListOfAgenciesApi, withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Agency?> list = [];
      for (var item in response.data['data']) {
        Agency agency = Agency.fromJson(item);
        list.add(agency);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<Agency?, Failure>> getAgencyByUid(int uid) async {
    Failure failure = Failure();
    final response =
        await ApiRequest.get('$getSearchAgency/$uid', withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success' && response.data['data'] != []) {
      Agency agency = Agency.fromJson(response.data['data']);

      return Left(agency);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<Agency?, Failure>> getMyAgencyDetails() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getAgencyDetails, withAuth: true);
 print(response);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      Agency agency = Agency.fromJson(response.data['data']);

      return Left(agency);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
  Future<Either<HostParticipation?, Failure>> getHostParticipation(int id) async {
    Failure failure = Failure();
    final response = await ApiRequest.get("${getHostparticipation}?user_id=${id}", withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      HostParticipation hostParticipation = HostParticipation.fromJson(response.data['data']);

      return Left(hostParticipation);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<Invite?>, Failure>> getMyInvites() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getMyInvitesApi, withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Invite?> list = [];
      for (var item in response.data['data']) {
        Invite invite = Invite.fromJson(item);
        if (invite.status == 'accepted') {
          // continue;
        }
        list.add(invite);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
 Future<Either<List<Request?>, Failure>> getMyRequests() async {
    Failure failure = Failure();
    final response = await ApiRequest.get(getMyRequestsApi, withAuth: true);
   print(response?.data);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Request?> list = [];
      for (var item in response.data['data']) {
        Request invite = Request.fromJson(item);
        if (invite.status == 'accepted') {
          // continue;
        }
        list.add(invite);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }
  Future<Either<String, Failure>> sendInviteToUser(String uid) async {
    Failure failure = Failure();
    final response =
        await ApiRequest.post('$sendInviteToUserApi$uid', null, withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> acceptInvite({required int uid}) async {
    Failure failure = Failure();
    final response =
        await ApiRequest.put('$sendInviteToUserApi$uid', null, withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> sendRequestToAgency(
      {required int uid}) async {
    Failure failure = Failure();
    final response = await ApiRequest.post('$sendRequestToAgencyApi$uid', null,
        withAuth: true);

    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<Request?>, Failure>> getRequestsForAgencyAdmin() async {
    print("response");
    Failure failure = Failure();
    final response =
        await ApiRequest.get(getRequestsForAgencyAdminApi, withAuth: true);
      print(response);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      List<Request?> list = [];
      for (var item in response.data['data']) {
        Request request = Request.fromJson(item);
        list.add(request);
      }
      return Left(list);
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> acceptRequest(String uid) async {
    Failure failure = Failure();
    final response = await ApiRequest.put(
        '$getRequestsForAgencyAdminApi/$uid', null,
        withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> declineRequest(String uid) async {
    Failure failure = Failure();
    final response = await ApiRequest.delete(
        '$declineRequestForAgencyAdminApi/$uid', null,
        withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<String, Failure>> removeHost(String uid) async {
    Failure failure = Failure();
    final response = await ApiRequest.delete(
        '$removeHostForAgencyAdminApi/$uid', null,
        withAuth: true);
    if (response == null) {
      failure = Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    if (response.data['status'] == 'success') {
      return const Left('success');
    }
    failure = Failure(
        type: FailureType.response,
        message: response.data['message'] ?? 'server error');
    return Right(failure);
  }

  Future<Either<List<User>, Failure>> getHosts({type = 'all', page = 1}) async {
    final response = await ApiRequest.get(
        '$hostingAgenciesUrl?type=$type&page=$page',
        withAuth: true);
    if (response == null) {
      final failure =
          Failure(message: 'network error', type: FailureType.network);
      return Right(failure);
    }
    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<User> list = [];
    for (final item in response.data['data']['data']) {
      User user = User.fromJson(item);
      list.add(user);
    }
    return Left(list);
  }

  Future<Either<Host?, Failure>> getHostDetails(type, userId) async {
    String url = '$hostDetailsUrl/$userId';
    switch (type) {
      case 'day':
        url += '?type=day';
        break;
      case 'month':
        url += '?type=month';
        break;
    }
    final response = await ApiRequest.get(url, withAuth: true);

    final failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    Host? host = response?.data['data'] != null
        ? Host.fromJson(response?.data['data'])
        : null;
    return Left(host);
  }

  Future<Either<List<Host>, Failure>> getHostsRecords(
      {required int? page}) async {
    Failure? failure = Failure();
    final Response? response;

    if (page != null) {
      response = await ApiRequest.get(
          '$getHostsRecordsUrl?type=month&page=$page',
          withAuth: true);
    } else {
      response = await ApiRequest.get('$getHostsRecordsUrl?type=month',
          withAuth: true);
    }
    failure = ResponseReader.checkResponse(response);
    if (failure != null) {
      return Right(failure);
    }
    List<Host> list = [];
    for (var item in response?.data['data']['data']) {
      Host host = Host.fromJson(item);
      list.add(host);
    }
    return Left(list);
  }
}
