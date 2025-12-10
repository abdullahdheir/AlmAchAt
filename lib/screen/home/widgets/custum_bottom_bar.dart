import 'package:alma_chat/screen/home/controller/home_controller.dart';
import 'package:alma_chat/screen/home/widgets/my_clipper.dart';
import 'package:alma_chat/screen/home/widgets/nav_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meta/meta.dart';
import '../../../Service/util.dart';
import '../../../app_controller.dart';
import '../../../widgets/profile_image_with_gif_fram.dart';
import '../../user_profile/profile/controller/profile_controller.dart';
import '../controller/bottom_bar_controller.dart';
import 'nav_custem_painter.dart';

typedef _LetIndexPage = bool Function(int value);

class CurvedNavigationBar extends StatefulWidget {
  final List<Widget> items;
  final int index;
  final Color color;
  final Color? buttonBackgroundColor;
  final Color backgroundColor;
  final ValueChanged<int>? onTap;
  final _LetIndexPage letIndexChange;
  final Curve animationCurve;
  final Duration animationDuration;
  final double height;

  CurvedNavigationBar({
    Key? key,
    required this.items,
    this.index = 0,
    this.color = Colors.white,
    this.buttonBackgroundColor,
    this.backgroundColor = Colors.blueAccent,
    this.onTap,
    _LetIndexPage? letIndexChange,
    this.animationCurve = Curves.easeOut,
    this.animationDuration = const Duration(milliseconds: 600),
    this.height = 65.0,
  })  : letIndexChange = letIndexChange ?? ((_) => true),
        assert(items != null),
        assert(items.length >= 1),
        assert(0 <= index && index < items.length),
        assert(0 <= height && height <= 75.0),
        super(key: key);

  @override
  CurvedNavigationBarState createState() => CurvedNavigationBarState();
}

class CurvedNavigationBarState extends State<CurvedNavigationBar>
    with SingleTickerProviderStateMixin {
       final ProfileController profileController = Get.find<ProfileController>();
       final HomeController hoemController = Get.find<HomeController>();
  final bottomController = Get.find<BottomController>();
  late double _startingPos;
  int _endingIndex = 0;
  late double _pos;
  double _buttonHide = 0;
  late Widget _icon;
  late AnimationController _animationController;
  late int _length;

  @override
  void initState() {
    super.initState();
    _icon = widget.items[widget.index];
    _length = widget.items.length;
    _pos = widget.index / _length;
    _startingPos = widget.index / _length;
    _animationController = AnimationController(vsync: this, value: _pos);
    _animationController.addListener(() {
      setState(() {
        _pos = _animationController.value;
        final endingPos = _endingIndex / widget.items.length;
        final middle = (endingPos + _startingPos) / 2;
        if ((endingPos - _pos).abs() < (_startingPos - _pos).abs()) {
          _icon = widget.items[_endingIndex];
        }
        _buttonHide =
            (1 - ((middle - _pos) / (_startingPos - middle)).abs()).abs();
      });
    });
  }

  @override
  void didUpdateWidget(CurvedNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      final newPosition = widget.index / _length;
      _startingPos = _pos;
      _endingIndex = widget.index;
      _animationController.animateTo(newPosition,
          duration: widget.animationDuration, curve: Curves.elasticIn);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //  if (bottomController.selectedIndex != widget.index) {
    //   final newPosition = widget.index / _length;
    //   _startingPos = _pos;
    //   _endingIndex = widget.index;
    //   _animationController.animateTo(newPosition,
    //       duration: widget.animationDuration, curve: Curves.elasticIn);
    // }
    Size size = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(
            20,
          ),
          topRight: Radius.circular(
            20,
          ),
        ),
      ),
      height: widget.height,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: <Widget>[
          ClipPath(
            clipper: MyClipper(_pos, _length, Directionality.of(context)),
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [
                  Color(0xcd7a05f8),
                  Color(0xcddf02f8),
                ]),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    20,
                  ),
                  topRight: Radius.circular(
                    20,
                  ),
                ),
              ),
              height: widget.height,
            ),
          ),
          Positioned(
            bottom: -65 - (75.0 - widget.height),
            left: Directionality.of(context) == TextDirection.rtl
                ? null
                : _pos * size.width,
            right: Directionality.of(context) == TextDirection.rtl
                ? _pos * size.width
                : null,
            width: size.width / _length,
            child: Transform.translate(
              offset: Offset(
                0,
                -74,
              ),
              child: _icon,
            ),
          ),
         
          //  Positioned(
          
          //   right: 0,
          //   bottom: 100,
          //   child: NavButton(
          //       onTap: _buttonTap,
          //       position: _pos,
          //       length: _length,
          //       index: 0,
          //       child: Center(child: widget.items[0]),
          //     ),
          // ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0 - (90.0 - widget.height),
            child: SizedBox(
                height: 100.0,
                child: Row(
                    children: widget.items.map((item) {
                  return   NavButton(
                    onTap: _buttonTap,
                    position: _pos,
                    length: _length,
                    index: widget.items.indexOf(item),
                    child: Center(child: item),
                  );
                }).toList())),
          ),
        ],
      ),
    );
  }

  void setPage(int index) {
    _buttonTap(index);
  }

  void _buttonTap(int index) {
    if (!widget.letIndexChange(index)) {
      return;
    }
    if (widget.onTap != null) {
      widget.onTap!(index);
    }
    final newPosition = index / _length;
    setState(() {
      _startingPos = _pos;
      _endingIndex = index;
      _animationController.animateTo(newPosition,
          duration: widget.animationDuration, curve: widget.animationCurve);
    });
  }
   
}
 getBottomBarItems(context) {

       final HomeController hoemController = Get.find<HomeController>();
  final bottomController = Get.find<BottomController>();
    final appController = Get.find<AppController>();
    return [
      Container(
        margin: EdgeInsets.only(bottom: 26),
        child: InkWell(
          // onTap: () => bottomController.selectedIndex.value = 0,
          child: SizedBox(
            height: MediaQuery.of(context).size.height / 12,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 13.50,
                      width: MediaQuery.of(context).size.height / 13.50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.purple,
                      ),
                      padding: const EdgeInsets.all(5),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(
                            100,
                          ),
                        ),
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                        image: DecorationImage(
                          image: AssetImage("assets/images/mainfram.gif"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      height: MediaQuery.of(context).size.height / 14,
                      width: MediaQuery.of(context).size.height / 14,
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: ClipRect(
                          child: Image.asset(
                            "assets/images/main.png",
                            height: MediaQuery.of(context).size.height / 19,
                            width: MediaQuery.of(context).size.height / 19,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
      SizedBox(
        height: MediaQuery.of(context).size.height / 10,
        width: MediaQuery.of(context).size.width / 7,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(
                  bottomController.selectedIndex.value == 1 ? 5 : 0),
              decoration: BoxDecoration(
                border: bottomController.selectedIndex.value == 1
                    ? Border.all(width: 2, color: Colors.white)
                    : null,
                color: bottomController.selectedIndex.value == 1
                    ? Colors.purple
                    : null,
                borderRadius: BorderRadius.all(
                  Radius.circular(
                    100,
                  ),
                ),
              ),
              height: MediaQuery.of(context).size.height /
                  (bottomController.selectedIndex.value == 1 ? 15.5 : 21.5),
              width: MediaQuery.of(context).size.height /
                  (bottomController.selectedIndex.value == 1 ? 15.5 : 21.5),
              child: ClipRect(
                child: ProfileImageWithGifFrame(
                  width: MediaQuery.of(context).size.height / 18.5,
                  height: MediaQuery.of(context).size.height / 18.5,
                  user: appController.user!,
                  ifEdited: false,
                ),
              ),
            ),
            SizedBox(
              height: Utils.iphoneSize(5, height: true),
            ),
            if (bottomController.selectedIndex.value != 1)
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    "profile".tr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      InkWell(
        // onTap: () => bottomController.selectedIndex.value = 2,
        child: SizedBox(
          height: MediaQuery.of(context).size.height / 10,
          width: MediaQuery.of(context).size.width / 7,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(
                          bottomController.selectedIndex.value == 2 ? 5 : 0),
                      decoration: BoxDecoration(
                        border: bottomController.selectedIndex.value == 2
                            ? Border.all(width: 2, color: Colors.white)
                            : null,
                        color: bottomController.selectedIndex.value == 2
                            ? Colors.purple
                            : null,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            100,
                          ),
                        ),
                      ),
                      height: MediaQuery.of(context).size.height /
                          (bottomController.selectedIndex.value == 2
                              ? 15.5
                              : 21.5),
                      width: MediaQuery.of(context).size.height /
                          (bottomController.selectedIndex.value == 2
                              ? 15.5
                              : 21.5),
                      child: ClipRect(
                        child: Image.asset(
                          "assets/images/privete.png",
                          width: MediaQuery.of(context).size.height / 18.5,
                          height: MediaQuery.of(context).size.height / 18.5,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Utils.iphoneSize(5, height: true),
                    ),
                    if (bottomController.selectedIndex.value != 2)
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            "messages".tr,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 8,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              Obx(
                () => bottomController.noUnreadMessages()
                    ? const SizedBox()
                    : Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            hoemController
                                .getUnreadMessagesCount(), // Replace with the actual count of unread messages
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
              ),

              // GetBuilder<AppController>(
              //   init: appController,
              //   builder: (controller) {
              //     log("Update this controller:");
              //     if (controller.unreadMessagesCount != null) {
              //       log("Count is: ${controller.unreadMessagesCount}");
              //     }
              //     return controller.noUnreadMessages()
              //         ? const SizedBox()
              //         : Positioned(
              //             top: 0,
              //             right: 0,
              //             child: Container(
              //               decoration: const BoxDecoration(
              //                 shape: BoxShape.circle,
              //                 color: Colors.red,
              //               ),
              //               padding: const EdgeInsets.all(6),
              //               child: Text(
              //                 controller
              //                     .getUnreadMessagesCount(), // Replace with the actual count of unread messages
              //                 style: const TextStyle(
              //                   color: Colors.white,
              //                   fontSize: 11,
              //                 ),
              //               ),
              //             ),
              //           );
              //   },
              // ),
            ],
          ),
        ),
      ),
      // InkWell(
      //   // onTap: () => bottomController.selectedIndex.value = 3,
      //   child: SizedBox(
      //     height: MediaQuery.of(context).size.height / 10,
      //     width: MediaQuery.of(context).size.width / 7,
      //     child: Column(
      //       children: [
      //         Container(
      //           padding: EdgeInsets.all(
      //               bottomController.selectedIndex.value == 3 ? 5 : 0),
      //           decoration: BoxDecoration(
      //             border: bottomController.selectedIndex.value == 3
      //                 ? Border.all(width: 2, color: Colors.white)
      //                 : null,
      //             color: bottomController.selectedIndex.value == 3
      //                 ? Colors.purple
      //                 : null,
      //             borderRadius: BorderRadius.all(
      //               Radius.circular(
      //                 100,
      //               ),
      //             ),
      //           ),
      //           height: MediaQuery.of(context).size.height /
      //               (bottomController.selectedIndex.value == 3 ? 15.5 : 21.5),
      //           width: MediaQuery.of(context).size.height /
      //               (bottomController.selectedIndex.value == 3 ? 15.5 : 21.5),
      //           child: ClipRect(
      //             child: Image.asset(
      //               "assets/images/posts.png",
      //               width: MediaQuery.of(context).size.height / 22.5,
      //               height: MediaQuery.of(context).size.height / 22.5,
      //               fit: BoxFit.fill,
      //             ),
      //           ),
      //         ),
      //         SizedBox(
      //           height: Utils.iphoneSize(5, height: true),
      //         ),
      //         if (bottomController.selectedIndex.value != 3)
      //           Flexible(
      //             child: FittedBox(
      //               fit: BoxFit.scaleDown,
      //               child: Text(
      //                 "المنشورات".tr,
      //                 maxLines: 2,
      //                 textAlign: TextAlign.center,
      //                 overflow: TextOverflow.ellipsis,
      //                 style: const TextStyle(
      //                   color: Colors.white,
      //                   fontWeight: FontWeight.bold,
      //                   fontSize: 8,
      //                 ),
      //               ),
      //             ),
      //           ),
      //       ],
      //     ),
      //   ),
      // ),
      InkWell(
        // onTap: () => bottomController.selectedIndex.value = 4,
        child: SizedBox(
          height: MediaQuery.of(context).size.height / 10,
          width: MediaQuery.of(context).size.width / 7,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(
                    bottomController.selectedIndex.value == 3 ? 5 : 0),
                decoration: BoxDecoration(
                  border: bottomController.selectedIndex.value == 3
                      ? Border.all(width: 2, color: Colors.white)
                      : null,
                  color: bottomController.selectedIndex.value == 3
                      ? Colors.purple
                      : null,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(
                      100,
                    ),
                  ),
                ),
                height: MediaQuery.of(context).size.height /
                    (bottomController.selectedIndex.value == 3 ? 15.5 : 21.5),
                width: MediaQuery.of(context).size.height /
                    (bottomController.selectedIndex.value == 3 ? 15.5 : 21.5),
                child: ClipRect(
                  child: Image.asset(
                    "assets/images/game.png",
                    width: MediaQuery.of(context).size.height / 23.5,
                    height: MediaQuery.of(context).size.height / 23.5,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(
                height: Utils.iphoneSize(5, height: true),
              ),
              if (bottomController.selectedIndex.value != 4)
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "games".tr,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 8,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ];
  }
