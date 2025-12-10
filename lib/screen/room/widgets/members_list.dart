import 'package:alma_chat/Service/util.dart';
import 'package:alma_chat/app_controller.dart';
import 'package:alma_chat/screen/room/controller/room_chat_controller.dart';
import 'package:alma_chat/screen/room/widgets/profile_room_card.dart';
import 'package:alma_chat/widgets/profile_image_with_gif_fram.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../Model/user.dart';
import '../../../Service/Debug/print.dart';
import '../controller/user_list_controller.dart';
import 'user_badges.dart';

class MembersList extends StatefulWidget {
  final int? micIndex;
  final String? type;
  final bool? shoudInvite;
  final appController = Get.find<AppController>();

  MembersList({this.micIndex, super.key, this.type, this.shoudInvite});
  @override
  State<MembersList> createState() => _MembersListState();
}

class _MembersListState extends State<MembersList> {
  RoomChatController controller = Get.find<RoomChatController>();
  UserListController userListController = Get.find<UserListController>();
  List<User?>? members = [];

  @override
  void initState() {
    initMembers();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          SizedBox(
            child: members!.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Center(
                      child: Text('no members'.tr),
                    ),
                  )
                : ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      final item = members![index];
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: Material(
                          color: Colors.white12,
                          elevation: 0,
                          borderRadius: BorderRadius.circular(10),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: 20, left: 20, bottom: 10, top: 20),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // Get.back();
                                      if (item?.uID != -1) {
                                        showModalBottomSheet(
                                            backgroundColor: Colors.transparent,
                                            context: Get.context!,
                                            builder: (context) {
                                              return ProfileRoomCard(
                                                member: item!,
                                                micIndex: -1,
                                              );
                                            });
                                      }
                                    },
                                    child: ProfileImageWithGifFrame(
                                        width: 35,
                                        height: 35,
                                        user: item,
                                        ifEdited: false),
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FittedBox(
                                          child: Text(
                                            Utils.fullName(user: item),
                                            style: const TextStyle(
                                                color: Colors.white),
                                            maxLines: 1,
                                            textDirection: Utils.isDirectionRTL(
                                                    Utils.fullName(user: item))
                                                ? TextDirection.rtl
                                                : TextDirection.ltr,
                                          ),
                                        ),
                                        UserBadges(user: item),
                                        if (widget.micIndex != null)
                                          Padding(
                                            padding: EdgeInsets.only(
                                                top: Utils.iphoneSize(20,
                                                    height: true)),
                                            child: InkWell(
                                              onTap: () {
                                                log('invite ${item?.uID} to mic: ${widget.micIndex}');
                                                controller.appController
                                                    .inviteMic(
                                                        userUid: item!.uID!,
                                                        roomUid: (controller
                                                            .room.value?.uID)!,
                                                        micIndex:
                                                            widget.micIndex!);
                                                Get.back();
                                              },
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: Colors.black87,
                                                  borderRadius:
                                                      BorderRadius.circular(24),
                                                ),
                                                child: Text(
                                                  'invite to mic'.tr,
                                                  style: const TextStyle(
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                          )
                                      ],
                                    ),
                                  ),
                                  if (widget.type == 'admin' &&
                                      // userListController.isAdmin &&
                                      index != 0)
                                    GestureDetector(
                                      onTap: () {
                                        controller.giveUserAdmin(
                                            roomUid:
                                                controller.room.value?.uID ??
                                                    -1,
                                            userUid: item?.uID ?? -1,
                                            type: 'revoke',
                                            appController:
                                                widget.appController);
                                        initMembers();
                                        Get.back();
                                      },
                                      child: Container(
                                        width: 15,
                                        height: 15,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                            child: Icon(
                                          Icons.dangerous_sharp,
                                          color: Colors.red,
                                        )),
                                      ),
                                    ),
                                  if (widget.type == 'admin' && index == 0)
                                    Container(
                                      width: 15,
                                      height: 15,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                          child: Icon(
                                        FontAwesomeIcons.chessKing,
                                        color: Colors.yellowAccent,
                                      )),
                                    ),
                                ]),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const SizedBox(
                          height: 5,
                        ),
                    itemCount: members!.length),
          ),
        ],
      ),
    );
  }

  initUserType() {
    List<User>? users = controller.room.value?.members;
    members = users;
  }

  initAdminType() {
    List<User?> adminMembers = [];
    adminMembers.add(controller.room.value?.owner);
    adminMembers.addAll(userListController.adminsList);
    members = adminMembers;
  }

  initMembers() {
    if (widget.type == 'admin') {
      initAdminType();
    } else {
      initUserType();
    }
  }
}
