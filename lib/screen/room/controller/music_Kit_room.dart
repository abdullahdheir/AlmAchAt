// import 'dart:async';
// import 'dart:typed_data';
//
// import 'package:flutter/material.dart';
// import 'package:livekit_client/livekit_client.dart';
//
// class AudioPublisher extends StatefulWidget {
//   @override
//   _AudioPublisherState createState() => _AudioPublisherState();
// }
//
// class _AudioPublisherState extends State<AudioPublisher> {
//   final String serverUrl = 'wss://your-server-url';
//   final String roomName = 'your-room-name';
//   final String participantName = 'your-participant-name';
//   final String audioTrackName = 'your-audio-track-name';
//
//   LiveKitClient? client;
//   Room? room;
//   AudioTrack? audioTrack;
//   StreamSubscription? audioStreamSubscription;
//
//   Future<void> initializeLiveKit() async {
//     client = LiveKitClient(serverUrl);
//     await client!.connect();
//     room = await client!.join(roomName, participantName);
//     audioTrack = AudioTrack(audioTrackName);
//     await audioTrack!.initialize();
//     await room!.publishAudioTrack(audioTrack!);
//     audioStreamSubscription = await AudioRecorder().start();
//     audioStreamSubscription!.onData((Uint8List data) {
//       audioTrack!.write(data);
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     initializeLiveKit();
//   }
//
//   @override
//   void dispose() {
//     audioStreamSubscription?.cancel();
//     audioTrack?.dispose();
//     room?.disconnect();
//     client?.close();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // your UI code here
//     );
//   }
// }
