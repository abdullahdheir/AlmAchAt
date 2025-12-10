class Roshambo {
  int? id;
  RoshamboStatus? status;
  int? userId;
  int? value;
  Roshambo({this.id, this.status, this.userId, this.value});
  Roshambo.fromJson(Map data) {
    id = data['id'];
    userId = data['user_id'];
    status = getStatus(data['status']);
    value = data['value'];
  }
  toJson() {
    return {
      'id': id,
      'user_id': userId,
      'status': getStatusString(status),
      'value': value
    };
  }

  getStatusString(RoshamboStatus? status) {
    if (status == RoshamboStatus.loading) return 'loading';
    if (status == RoshamboStatus.finished) return 'finished';
    return null;
  }

  getStatus(String st) {
    if (st == 'loading') return RoshamboStatus.loading;
    if (st == 'finished') return RoshamboStatus.finished;
    return null;
  }
}

enum RoshamboStatus { loading, finished }
