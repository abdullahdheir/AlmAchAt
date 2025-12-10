class LuckNum {
  int? id;
  LuckNumStatus? status;
  int? userId;
  int? value;
  LuckNum({this.id, this.status, this.userId, this.value});
  LuckNum.fromJson(Map data) {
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

  getStatusString(LuckNumStatus? status) {
    if (status == LuckNumStatus.loading) return 'loading';
    if (status == LuckNumStatus.finished) return 'finished';
    return null;
  }

  getStatus(String st) {
    if (st == 'loading') return LuckNumStatus.loading;
    if (st == 'finished') return LuckNumStatus.finished;
    return null;
  }
}

enum LuckNumStatus { loading, finished }
