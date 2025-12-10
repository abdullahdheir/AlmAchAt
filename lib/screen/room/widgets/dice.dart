class Dice {
  int? id;
  DiceStatus? status;
  int? userId;
  int? value;
  Dice({this.id, this.status, this.userId, this.value});
  Dice.fromJson(Map data) {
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

  getStatusString(DiceStatus? status) {
    if (status == DiceStatus.loading) return 'loading';
    if (status == DiceStatus.finished) return 'finished';
    return null;
  }

  getStatus(String st) {
    if (st == 'loading') return DiceStatus.loading;
    if (st == 'finished') return DiceStatus.finished;
    return null;
  }
}

enum DiceStatus { loading, finished }
