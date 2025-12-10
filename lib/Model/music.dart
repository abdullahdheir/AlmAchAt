class Music {
  String? name;
  String? file;
  int? id;
  bool? loading = false;
  bool? playing = false;

  Music({this.file, this.id, this.name, this.loading, this.playing});

  Music.fromJson(Map data)
      : id = data['id'],
        name = data['name'],
        file = data['file'];
}
