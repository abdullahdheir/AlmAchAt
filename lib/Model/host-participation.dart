class HostParticipation {
  final String? days;
  final String? hours;
  final String? dailyDoniation;
  final String? numOfDonitores;
  HostParticipation(
      {this.days, this.dailyDoniation, this.hours, this.numOfDonitores});

  factory HostParticipation.fromJson(Map<String, dynamic> json) {
    return HostParticipation(
        hours: json['hours'].toString(),
        days: json['days'].toString(),
        dailyDoniation: json['today_gifts'].toString(),
        numOfDonitores: json['total_supporter'].toString());
  }
}
