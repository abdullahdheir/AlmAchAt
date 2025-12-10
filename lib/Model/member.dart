import 'package:flutter_webrtc/flutter_webrtc.dart';

import 'user.dart';

class Member {
  User? user;
  RTCPeerConnection? conn;
  int? mic;
  late MediaStream stream;
  RTCVideoRenderer renderer = RTCVideoRenderer();
  Member({this.user, this.conn, this.mic});
}
