import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../Model/music.dart';
import '../../../Repository/music_library_repository.dart';
import '../../../Service/string_tools.dart';
import '../../../app_controller.dart';

class MusicLibraryController extends GetxController {
  final MusicLibraryRepository repository;
  MusicLibraryController(this.repository);
  final appController = Get.find<AppController>();
  final roomChatController = Get.find<RoomChatController>();
  RxList<Music> music = <Music>[].obs;
  final RxBool _loading = true.obs;
  final RxDouble _uploadProgress = 0.0.obs;
  AudioPlayer player = AudioPlayer();
  final Rxn<Music> _playingNow = Rxn();

  double get uploadProgress => _uploadProgress.value;
  bool get loading => _loading.value;
  Music? get playingNow => _playingNow.value;

  @override
  void onInit() {
    fetchMusic();
    appController.client.on('play_music', onMusicEvent);
    appController.client.on('playPause', onPlayPause);
    player.onPlayerComplete.listen((event) {
      _playingNow.value = null;
      for (Music item in music) {
        item.playing = false;
      }
      update();
    });

    super.onInit();
  }

  @override
  Future<void> onClose() async {
    super.onClose();
    await player.stop();
    await player.dispose();
    appController.client.off('play_music');
    appController.client.off('playPause');
    log('============= music player disposed============');
    super.onClose();
  }

  onMusicEvent(data) async {
    log('================music================');
    log(data);
    if (data['music'] != null) {
      Music song = Music.fromJson(data['music']);
      String url = '$STORAGE_URL${data["music"]["music"]}';
      log(song.id == _playingNow.value?.id);
      // if (song.id == _playingNow.value?.id) return;
      _playingNow.value = song;
      _playingNow.value?.playing = true;
      final index = music.indexWhere((element) => element.id == song.id);
      if (index != -1) {
        music[index].playing = true;
      }
      refresh();
      await player.stop();
      await player.play(UrlSource(url),
          mode: PlayerMode.mediaPlayer,
          position: Duration(milliseconds: data['position'] ?? 0));
      // position: Duration(milliseconds: data['position'] ?? 0));
    }
  }

  pickMp3() async {
    if (!await Permission.storage.status.isGranted) {
      await Permission.storage.request();
    }

    final pickResult =
        await FilePicker.platform.pickFiles(allowMultiple: false);
    final file = pickResult?.files[0];
    if (file != null) {
      _uploadProgress.value = 0.0;
      log('file picked ${file.path}');
      final nameParts = file.path!.split('/');
      Music m = Music(name: nameParts[nameParts.length - 1], loading: true);
      music.add(m);
      music.refresh();
      refresh();
      final result = await repository.upload(file.path!, onUploadProgress);
      result.fold(
        (l) {
          music.removeLast();
          music.add(l);
          music.refresh();
          refresh();
        },
        (r) {
          music.removeLast();
          music.refresh();
          refresh();
          Utils.showToast(r.message!);
        },
      );
    }
  }

  pause() async {
    appController.client.emit('playPause', {
      'room_uid': roomChatController.room.value?.uID.toString(),
      'type': 'pause'
    });
    await Future.delayed(const Duration(milliseconds: 300));
  }

  play() {
    appController.client.emit('playPause', {
      'room_uid': roomChatController.room.value?.uID.toString(),
      'type': 'play'
    });
  }

  fetchMusic() async {
    _loading.value = true;
    refresh();
    final result = await repository.music();
    result.fold((l) {
      music.value = l;
      music.refresh();
    },
        (r) => Get.showSnackbar(GetSnackBar(
              message: r.message,
            )));
    _loading.value = false;
    refresh();
  }

  onUploadProgress(int count, int total) {
    _uploadProgress.value = (count * 100) / total;
    refresh();
  }

  playMusic(int id) async {
    if (player.state == PlayerState.stopped || id != playingNow?.id) {
      appController.client.emit('play_music', {
        'music_id': id,
        'room_uid': roomChatController.room.value?.uID.toString()
      });
    } else if (player.state == PlayerState.paused) {
      play();
    }
  }

  sendPlayForNewMember() async {
    if (playingNow != null) {
      final position = await player.getCurrentPosition();
      appController.client.emit('play_music', {
        'music_id': playingNow?.id,
        'room_uid': roomChatController.room.value?.uID.toString(),
        'position': position?.inMilliseconds,
      });
    }
  }

  onPlayPause(data) {
    final index = music.indexWhere((element) => element.id == playingNow?.id);
    switch (data['type']) {
      case 'play':
        if (player.state == PlayerState.paused) {
          player.resume();
          if (index != -1) {
            music[index].playing = true;
            _playingNow.value?.playing = true;
          }
        }
        break;
      case 'pause':
        if (player.state == PlayerState.playing) {
          player.pause();
          if (index != -1) {
            music[index].playing = false;
            _playingNow.value?.playing = false;
          }
        }
        break;
      case 'stop':
        if (player.state == PlayerState.playing ||
            player.state == PlayerState.paused) {
          player.stop();
          if (index != -1) {
            _playingNow.value?.playing = false;
            music[index].playing = false;
          }
        }
        break;
    }
    music.refresh();
    refresh();
  }

  canPlay() {
    final member = roomChatController.room.value?.members
        ?.firstWhere((element) => element.id == appController.user?.id);
    if (member?.role == 'admin' || member?.role == 'owner') {
      return true;
    }
    return false;
  }

  Future<String> playDurationInfo() async {
    Duration? currentDuration = await player.getCurrentPosition();
    currentDuration.toString();
    return currentDuration != null ? currentDuration.toString() : '';
  }

  Duration parseDuration(String s) {
    List<String> time = StringTools.split(s, ':');
    int hours = 0;
    int minutes = 0;
    int seconds = 0;
    hours = int.parse(time[0]);
    minutes = int.parse(time[1]);
    seconds = double.parse(time[2]).toInt();
    // print(double.parse(time[2]).toInt());
    return Duration(hours: hours, minutes: minutes, seconds: seconds);
  }

  deleteMusic(int? id) async {
    if (id == null) return;
    music.removeWhere((element) => element.id == id);
    music.refresh();
    refresh();
    final result = await repository.deleteMusic(id);
    result.fold((l) {
      log('music item delete $id');
      appController.client.emit('playPause', {
        'room_uid': roomChatController.room.value?.uID.toString(),
        'type': 'stop'
      });
    }, (r) {
      Utils.showToast(r.message!);
      fetchMusic();
    });
  }
}
