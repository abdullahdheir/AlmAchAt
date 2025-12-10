class Failure {
  FailureType? type;
  String? message;

  Failure({this.message, this.type});
}

enum FailureType {
  network,
  response,
  noData,
}
