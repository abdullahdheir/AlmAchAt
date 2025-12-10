import 'dart:async';

import 'package:alma_chat/Service/Config/urls.dart';
import 'package:alma_chat/Service/Debug/print.dart';
import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../Model/music.dart';
import '../../../Model/user.dart';
import '../../../Repository/music_library_repository.dart';
import '../../../Service/string_tools.dart';
import '../../../app_controller.dart';

class MusicLibraryController extends GetxController {
  final MusicLibraryRepository repository;
  MusicLibraryController(this.repository);
  final appController = Get.find<AppController>();
  var roomChatController = Get.find<RoomChatController>();
  RxList<Music> music = <Music>[].obs;
  int? userId;
  Rx<Music> currentMusic = Music().obs;
  final RxBool _loading = true.obs;
  bool isMusicMute = false;
  RxBool? isUser;
  final RxString rePlayMusic = "norepeat".obs;
  final rePlayMusicValues = [
    "norepeat",
    "onerepeat",
    "morerepeat",
  ];
  final RxDouble _uploadProgress = 0.0.obs;
  AudioPlayer player = AudioPlayer();
  Rxn<Music> _playingNow = Rxn();
  final RxString _musicUrl = ''.obs;
  double get uploadProgress => _uploadProgress.value;
  bool get loading => _loading.value;
  Music? get playingNow => _playingNow.value;
  RxDouble soundVolume = 0.5.obs;
  Rx<Duration> duration = const Duration(minutes: 0, seconds: 0).obs;
  Rx<Duration> position = const Duration(minutes: 0, seconds: 0).obs;
  late StreamSubscription<Duration> positionStream;
  late StreamSubscription<Duration?> durationStream;
  late StreamSubscription<double> volumeStream;
  @override
  void onInit() {
    initPlayerListerners();
    fetchMusic();
    appController.client.on('play_music', onMusicEvent);
    appController.client.on('playPause', onPlayPause);
    appController.client.on('update_music_volume', onVolumeChange);

    super.onInit();
  }

  disposePlayerListerners() {
    volumeStream.cancel();
    durationStream.cancel();
    positionStream.cancel();
  }

  initPlayerListerners() {
    positionStream = player.positionStream.listen(
      (event) {
       if(isUser?.value??false){
         position.value = event;
        
       }

        if (player.duration != null) {
          if (event.inSeconds == player.duration!.inSeconds) {
            if (rePlayMusic.value == "norepeat") {
              player.seek(const Duration(seconds: 0));
              goNextSong();
            } else if (rePlayMusic.value == "onerepeat") {
              rePlayMusic.value = "norepeat";
              player.seek(const Duration(seconds: 0));
              playMusic(playingNow!.id!);
              Utils.showUpperSnackBar("playonce".tr);
            } else {
              player.seek(const Duration(seconds: 0));
              playMusic(playingNow!.id!);
            }
          }
        }
      },
    );
    durationStream = player.durationStream.listen(
      (event) {
        if (event != null) {
        
            if(isUser?.value??false){
          duration.value = event;
       }
        }
      },
    );
    volumeStream = player.volumeStream.listen(
      (event) {
        soundVolume.value = event;
      },
    );
  }

  @override
  void onClose() {
    // player.stop();
    player.dispose();
    volumeStream.cancel();
    durationStream.cancel();
    positionStream.cancel();
    appController.client.off('play_music');
    appController.client.off('playPause');
    appController.client.off('update_music_volume');
    log('============= music player disposed============');
    super.onClose();
  }

  void onMusicEvent(data) async {
    log('================music================');
    log(data);
    userId = data["user_id"];

    if (data["new_member_id"] ==
        null /*||data["playing"] == null || data["playing"] == false*/) {
      _onMusicEvent(data);
    } else {
      if (data["new_member_id"] == appController.user!.id) {
        _onMusicEvent(data);
      }
    }
    // _onMusicEvent(data);
  }

  _onMusicEvent(data) async {
    if (data['music'] != null) {
      if (data["user_id"] == appController.user!.id) {
        isUser = true.obs;
      } else {
        isUser = false.obs;
      }
      player.setVolume(soundVolume.value);
      Music song = Music.fromJson(data['music']);
     if(data["user_id"]!=appController.user!.id){
       currentMusic.value = song;
     }
      String url = '$STORAGE_URL${data["music"]["music"]}';
      log("Check if: ${song.id == _playingNow.value?.id}");
      if (song.id == _playingNow.value?.id) {
        // log("Check if player is playing: ${_playingNow.value?.playing}");
        _playingNow.value?.playing = true;
        final index = music.indexWhere((element) => element.id == song.id);
        if (index != -1) {
          music[index].playing = true;
        }
        refresh();
        player.seek(Duration(milliseconds: data['position']));
        await player.play();
      } else {
        _playingNow.value = song;
        _playingNow.value?.playing = true;
        final index = music.indexWhere((element) => element.id == song.id);
        if (index != -1) {
          music[index].playing = true;
        }
        refresh();
        log("Music Url: $url");
        _musicUrl.value = url;
        try {
          await player.setUrl(
            url,
            initialPosition: Duration(milliseconds: data['position'] ?? 0),
          );
          // await player.pause();
          await player.play();
        } on PlayerInterruptedException catch (_, stacktrace) {
          log(stacktrace);
          player.dispose();
        }
      }
    }
  }

  _onPlayingMusicEvent(data) async {
    if (data['music'] != null) {
      player.setVolume(soundVolume.value);
      Music song = Music.fromJson(data['music']);
      String url = '$STORAGE_URL${data["music"]["music"]}';
      _playingNow.value = song;
      _playingNow.value?.playing = true;
      final index = music.indexWhere((element) => element.id == song.id);
      if (index != -1) {
        music[index].playing = true;
      }
      refresh();
      log("Music Url: $url");
      _musicUrl.value = url;
      try {
        await player.setUrl(
          url,
          initialPosition: Duration(milliseconds: data['position'] ?? 0),
        );

        await player.play();
      } on PlayerInterruptedException catch (_, stacktrace) {
        log(stacktrace);
        player.dispose();
      }
    }
  }

  addFiveSecondes() async {
    if (isUser!.value) {
      Duration position = Duration();
      if (player.position.inSeconds + 5 < player.duration!.inSeconds) {
        player.pause();
        position = Duration(seconds: player.position.inSeconds + 5);
        await player.seek(position).then((value) {});
        playMusic(playingNow!.id!);
      } else {
        position = Duration(
            seconds: player.position.inSeconds +
                (player.duration!.inSeconds - player.position.inSeconds));
        goNextSong();
      }
    }
  }

  subFiveSecondes() async {
    print(isUser!);
    if (isUser!.value) {
      Duration position = Duration();

      if (player.position.inSeconds > 4) {
        player.pause();
        position = Duration(seconds: player.position.inSeconds - 5);
      } else {
        position = const Duration(seconds: 0);
      }
      await player.seek(position).then((value) => null);
      playMusic(playingNow!.id!);
    }
  }

  goPreviosSong() async {
    if (playingNow != null) {
      if (isUser!.value) {
        if (music.length > 1) {
          Music previosSong = Music();
          final currentIndex =
              music.indexWhere((element) => element.id == playingNow!.id);
          if (currentIndex != 0) {
            previosSong = music[currentIndex - 1];
          } else {
            previosSong = music[music.length - 1];
          }
          playMusic(previosSong.id!);
        } else {
          pause();
          Utils.showUpperSnackBar('uploadsongs'.tr);
        }
      }
    } else {
      Utils.showUpperSnackBar('uploadsong'.tr);
    }
  }

  goNextSong() async {
    if (playingNow != null) {
      if (isUser!.value) {
        if (music.length > 1) {
          Music previosSong = Music();
          final currentIndex =
              music.indexWhere((element) => element.id == playingNow!.id);
          if (currentIndex != music.length - 1) {
            previosSong = music[currentIndex + 1];
          } else {
            previosSong = music[0];
          }

          playMusic(previosSong.id!);
        } else {
          pause();
          Utils.showUpperSnackBar('uploadsongs'.tr);
        }
      }
    } else {
      Utils.showUpperSnackBar('uploadsong'.tr);
    }
  }

  void pickMp3() async {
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

  void pause() async {
    print("playPause");
    appController.client.emit(
      'playPause',
      {
        'room_uid': roomChatController.room.value?.uID.toString(),
        'type': 'pause',
      },
    );
    await Future.delayed(const Duration(milliseconds: 100));
  }

  void play() {
    appController.client.emit(
      'playPause',
      {
        'room_uid': roomChatController.room.value?.uID.toString(),
        'type': 'play',
      },
    );
  }

  void fetchMusic() async {
    _loading.value = true;
    refresh();
    final result = await repository.music();
    result.fold(
      (l) {
        music.value = l;
        music.refresh();
      },
      (r) => Get.showSnackbar(GetSnackBar(
        message: r.message,
      )),
    );
    _loading.value = false;
    refresh();
  }

  void onUploadProgress(int count, int total) {
    _uploadProgress.value = (count * 100) / total;
    refresh();
  }

  void playMusic(int id) async {
    // if (isUser == null) {
    //   emitPlayEvent(id);
    // } else {
    //   if (isUser!.value) {
    //     emitPlayEvent(id);
    //   } else {}
    // }
    emitPlayEvent(id);

    // print(player.playing);
    // if (!player.playing || id != playingNow?.id) {
    //   print("playMusic");
    //     if (id != playingNow?.id) {
    //     player.seek(const Duration(seconds: 0));
    //   }
    //   appController.client.emit(
    //     'play_music',
    //     {
    //       'music_id': id,
    //       'room_uid': roomChatController.room.value?.uID.toString(),
    //       'position': player.position.inMilliseconds,
    //     },
    //   );

    // } else if (_musicUrl.value.isNotEmpty) {
    //   play();
    // }
  }

  emitPlayEvent(int id) {
   userId==null? userId = appController.user!.id:userId;
    if (userId == appController.user!.id) {
      _playMusic(id);
    } else {
      appController.client.emit(
        'playPause',
        {
          'room_uid': roomChatController.room.value?.uID.toString(),
          'type': 'stop',
        },
      );
      Future.delayed(Duration(seconds: 2), () {
        _playMusic(id);
      });
    }
  }

  _playMusic(int id) {
    currentMusic.value = music.firstWhere((element) => element.id == id);

    if (id != playingNow?.id) {
      player.seek(const Duration(seconds: 0));
    }

    appController.client.emit(
      'play_music',
      {
        'music_id': id,
        'room_uid': roomChatController.room.value?.uID.toString(),
        'position': player.position.inMilliseconds,
      },
    );
    duration.value = player.duration ?? Duration(minutes: 5, seconds: 4);
    position.value = player.position;
  }

  void sendPlayForNewMember(User? user) async {
    print(user!.toJson());

    if (playingNow != null) {
      if (!player.playing) return;
      final position = player.position;
      final pos = Duration(milliseconds: position.inMilliseconds + 20);
      appController.client.emit(
        'play_music',
        {
          'music_id': playingNow?.id,
          'room_uid': roomChatController.room.value?.uID.toString(),
          'position': pos.inMilliseconds,
          'playing': player.playing,
          'new_member_id': user.id
        },
      );
    }
  }

  void onPlayPause(data) {
    log("onPlayPause: $data");
    final index = music.indexWhere((element) => element.id == playingNow?.id);
    switch (data['type']) {
      case 'play':
        if (!player.playing) {
          player.pause();
          if (index != -1) {
            music[index].playing = true;
            _playingNow.value?.playing = true;
          }
        }
        break;
      case 'pause':
        if (player.playing) {
          player.pause();
          if (index != -1) {
            music[index].playing = false;
            _playingNow.value?.playing = false;
          }
        }
        break;
      case 'stop':
        if (player.playing || !player.playing) {
          player.stop();
          disposePlayerListerners();
          player = AudioPlayer();
          initPlayerListerners();
          duration.value = Duration(seconds: 0, minutes: 0);
          position.value = Duration(seconds: 0, minutes: 0);
          _playingNow.value?.id = null;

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

  void onVolumeChange(data) {
    if (!isMusicMute) {
      player.setVolume(data["volume"].toDouble());
    }
  }

  bool canPlay() {
    final member = roomChatController.room.value?.members
        ?.firstWhere((element) => element.id == appController.user?.id);
    if (member?.role == 'admin' || member?.role == 'owner') {
      return true;
    }
    return false;
  }

  Future<String> playDurationInfo() async {
    Duration? currentDuration = player.duration;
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
    return Duration(hours: hours, minutes: minutes, seconds: seconds);
  }

  void deleteMusic(int? id) async {
    if (id == null) return;
    music.removeWhere((element) => element.id == id);
    final playingId = playingNow?.id;
    if (id == playingId) {
      _playingNow = Rxn();
    }
    // _playingNow = Rxn();
    music.refresh();
    refresh();
    final result = await repository.deleteMusic(id);
    result.fold(
      (l) {
        log('music item delete $id');
        if (id == playingId) {
          appController.client.emit(
            'playPause',
            {
              'room_uid': roomChatController.room.value?.uID.toString(),
              'type': 'stop',
            },
          );
          player.stop();
        }
      },
      (r) {
        Utils.showToast(r.message!);
        fetchMusic();
      },
    );
  }
  deleteAllMusic(){
    if(music.isNotEmpty){
      music.forEach((element) {
       repository.deleteMusic(element.id!);

      });
    }
       appController.client.emit(
            'playPause',
            {
              'room_uid': roomChatController.room.value?.uID.toString(),
              'type': 'stop',
            },
          );
          player.stop();
  }

  changeVolume(double vol) {
    if (isUser!.value) {
      soundVolume.value = vol;
      final roomController = Get.find<RoomChatController>();
      final appController = Get.find<AppController>();
      final roomUid = roomController.room.value!.uID;
      print(roomUid);
      appController.changeVolume(roomUid: roomUid!, vol: vol);
    }
  }

  changeRepeatStatus() {
    final index =
        rePlayMusicValues.indexWhere((element) => element == rePlayMusic.value);
    if (index == rePlayMusicValues.length - 1) {
      rePlayMusic.value = rePlayMusicValues[0];
    } else {
      rePlayMusic.value = rePlayMusicValues[index + 1];
    }
  }
}
