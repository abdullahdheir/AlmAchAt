
import 'package:alma_chat/Service/util.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class GameScreen extends StatefulWidget {
  final bool fullScreen;
  const GameScreen({super.key,this.fullScreen=true});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
// late UnityWidgetController _unityWidgetController;

   static final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body:  WillPopScope(
          onWillPop: () async {
    //  _unityWidgetController.pause();
     
    //  _unityWidgetController.dispose();
            // Pop the category page if Android back button is pressed.
            return true;
          },
          child: Container(
            color: Colors.transparent,
           
            child: Text("")
            
            
            /* UnityWidget(
        
             useAndroidViewSurface: true,
            
              onUnityCreated: (controller) {
                print("onUnityCreated");
             
    _unityWidgetController = controller; 
   _unityWidgetController.resume();
     
  },
 
  
              fullscreen: widget.fullScreen,
              onUnitySceneLoaded: (message) {
                 print("onUnitySceneLoaded");
               
              },
              onUnityUnloaded: () {
                     print("onUnityUnloaded"); 
                   
              },
            
            ),*/
          ),
        ),
      
    );
  }

  @override
  void dispose() {

    // _unityWidgetController.pause();
    //  _unityWidgetController.unload();
    super.dispose();
  }
}