import 'package:alma_chat/Service/Router/routes.dart';
import 'package:alma_chat/screen/about/screens/privacy_policy.dart';
import 'package:alma_chat/screen/about/screens/service%20terms.dart';
import 'package:alma_chat/screen/agency/bindings/agency_binding.dart';
import 'package:alma_chat/screen/agency/screens/agency_screen.dart';
import 'package:alma_chat/screen/auth/auth.dart';
import 'package:alma_chat/screen/auth/complete_info/complete_info.dart';
import 'package:alma_chat/screen/auth/congrats/screen/congrats.dart';
import 'package:alma_chat/screen/auth/login/binding/login_binding.dart';
import 'package:alma_chat/screen/auth/login/screen/login.dart';
import 'package:alma_chat/screen/auth/register/binding/register_binding.dart';
import 'package:alma_chat/screen/auth/register/screen/register.dart';
import 'package:alma_chat/screen/bag/binding/bag_binding.dart';
import 'package:alma_chat/screen/bag/screen/bag_screen.dart';
import 'package:alma_chat/screen/charge_system/bindings/charge_biniding.dart';
import 'package:alma_chat/screen/charge_system/screens/charge_screen.dart';
import 'package:alma_chat/screen/games/fruits_game/view/fruits_game_screen.dart';
import 'package:alma_chat/screen/home/bindings/main_home_bind.dart';
import 'package:alma_chat/screen/home/screens/home.dart';
import 'package:alma_chat/screen/home/screens/party/screen/party.dart';
import 'package:alma_chat/screen/host_management/binding/main_host_binding.dart';
import 'package:alma_chat/screen/host_management/screens/host_list_screen.dart';
import 'package:alma_chat/screen/host_management/screens/invite_host_screen.dart';
import 'package:alma_chat/screen/host_management/screens/main_host_screen.dart';
import 'package:alma_chat/screen/host_management/screens/show_orders_screen.dart';
import 'package:alma_chat/screen/levels/binding/levels_binding.dart';
import 'package:alma_chat/screen/levels/screens/all_levels_screen.dart';
import 'package:alma_chat/screen/levels/screens/main_level_screen.dart';
import 'package:alma_chat/screen/notifications/binding/notifications_binding.dart';
import 'package:alma_chat/screen/notifications/screens/no_notifications_screen.dart';
import 'package:alma_chat/screen/posts/screen/add_post_screen.dart';
import 'package:alma_chat/screen/posts/screen/posts_screen.dart';
import 'package:alma_chat/screen/private_messages/outer/binding/chats_binding.dart';
import 'package:alma_chat/screen/private_messages/outer/screens/no_chats_screen.dart';
import 'package:alma_chat/screen/room/binding/room_chat_binding.dart';
import 'package:alma_chat/screen/room/screens/chat_view.dart';
import 'package:alma_chat/screen/room/screens/room_settings.dart';
import 'package:alma_chat/screen/room/widgets/share_room.dart';
import 'package:alma_chat/screen/search/binding/seach_binding.dart';
import 'package:alma_chat/screen/security/binding/security_binding.dart';
import 'package:alma_chat/screen/security/screen/security_screen.dart';
import 'package:alma_chat/screen/settings/binding/settings_binding.dart';
import 'package:alma_chat/screen/settings/screens/black_list_screen.dart';
import 'package:alma_chat/screen/settings/screens/settings_screen.dart';
import 'package:alma_chat/screen/splash/binding/splash_binding.dart';
import 'package:alma_chat/screen/splash/screen/splash.dart';
import 'package:alma_chat/screen/store/bindings/store_binding.dart';
import 'package:alma_chat/screen/store/screens/products_screen.dart';
import 'package:alma_chat/screen/system_messages/binding/system_messages_binding.dart';
import 'package:alma_chat/screen/system_messages/screen/system_messages_screen.dart';
import 'package:alma_chat/screen/trophy/binding/trophy_binding.dart';
import 'package:alma_chat/screen/user_profile/create%20room/binding/create_room_binding.dart';
import 'package:alma_chat/screen/user_profile/create%20room/screen/create_room.dart';
import 'package:alma_chat/screen/user_profile/profile/binding/profile_binding.dart';
import 'package:alma_chat/screen/user_profile/profile/binding/visit_profile_binding.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/edit_profile.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/profile.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/screen_profile_details.dart';
import 'package:alma_chat/screen/user_profile/profile/screens/visit_user.dart';
import 'package:alma_chat/screen/wallet/screens/buy_coins.dart';
import 'package:alma_chat/screen/wallet/screens/wallet_screen.dart';
import 'package:get/get.dart';

import '../../injections.dart';
import '../../screen/about/binding/about_binding.dart';
import '../../screen/agency/screens/join_invitation_screen.dart';
import '../../screen/agency/screens/join_requests_screen.dart';
import '../../screen/auth/auth_binding.dart';
import '../../screen/auth/complete_info/complete_info_binding.dart';
import '../../screen/auth/congrats/binding/congrats_binding.dart';
import '../../screen/bannar/screen/bannar_screen.dart';
import '../../screen/direct_support/bindings/direct_support_binding.dart';
import '../../screen/direct_support/views/direct_support_view.dart';
import '../../screen/games/fruits_game/binding/fruits_Game_binding.dart';
import '../../screen/home/screens/party/binding/party_binding.dart';
import '../../screen/host_management/binding/hosts_list_binding.dart';
import '../../screen/host_management/binding/invite_host_binding.dart';
import '../../screen/host_management/binding/show_orders_binding.dart';
import '../../screen/levels/screens/all_level_prizes.dart';
import '../../screen/notifications/screens/notifications_screen.dart';
import '../../screen/private_messages/inner/screens/chat_screen.dart';
import '../../screen/private_messages/outer/screens/outer_chats_screen.dart';
import '../../screen/room/binding/deep_link_binding.dart';
import '../../screen/room/screens/seat_reservation.dart';
import '../../screen/search/screens/no_search_results_screen.dart';
import '../../screen/search/screens/search_screen.dart';
import '../../screen/trophy/screens/trophy_main_screen.dart';
import '../../screen/vip/binding/vip_binding.dart';
import '../../screen/vip/screens/vip_screen.dart';
import '../../screen/wallet/bindings/wallet_binding.dart';

final pages = <GetPage>[
  GetPage(
    name: AppRoute.SPLASH,
    page: () => const Splash(),
    binding: SplashBinding(),
  ),
  GetPage(
    name: AppRoute.CNGRATES,
    page: () => const Congrats(),
    binding: CongratsBinding(),
  ),
  // GetPage(
  //   name: AppRoute.PIN,
  //   page: () => Pin(),
  // ),
  GetPage(
    name: AppRoute.Auth,
    page: () => const Auth(),
    binding: AuthBinding(),
  ),
  GetPage(
    name: AppRoute.REGISTER,
    page: () => const Register(),
    binding: RegisterBinding(),
  ),
  GetPage(
    name: AppRoute.COMPLETE_INFO,
    page: () => const CompleteInfo(),
    binding: CompleteInfoBinding(),
  ),
  GetPage(
    name: AppRoute.LOGIN,
    page: () => const Login(),
    binding: LoginBinding(),
  ),

  // GetPage(
  //   name: AppRoute.HOMESC,
  //   page: () => HomeScreen(),
  //   binding: HomeBinding(),
  // ),
  GetPage(
    name: AppRoute.MAIN_HOME,
    page: () => Home(),
    binding: MainHomeBinding(),
  ),
  GetPage(
      name: AppRoute.ROOM_CHAT,
      page: () => const RoomChatView(),
      binding: RoomChatBinding()),
  GetPage(
    name: AppRoute.PARTY,
    page: () => const Party(),
    binding: PartyBinding(),
  ),
  GetPage(
    name: AppRoute.PROFILE,
    page: () => const Profile(),
    binding: ProfileBinding(),
  ),
  GetPage(
    name: AppRoute.PROFILE_DETAILS,
    page: () => const ScreenProfileDetails(),
    transition: Transition.upToDown,
    // binding: ProfileBinding(),
  ),
  GetPage(
    name: AppRoute.EDIT_PROFILE,
    page: () => EditProfile(),
    // binding: ProfileBinding(),
  ),

  GetPage(
    name: AppRoute.NO_NOTIFICATIONS,
    page: () => const NoNotificationsScreen(),
    binding: NotificationsBinding(),
  ),
  GetPage(
    name: AppRoute.NOTIFICATIONS,
    page: () => const NotificationsScreen(),
    binding: NotificationsBinding(),
  ),
  GetPage(
    name: AppRoute.NO_SEARCH_RESULTS,
    page: () => const NoSearchResultsScreen(),
    binding: SearchBinding(),
  ),
  GetPage(
    name: AppRoute.SEARCH_RESULTS,
    page: () => const SearchResultsScreen(),
    binding: SearchBinding(),
  ),
  GetPage(
    name: AppRoute.SYSTEM_MESSAGES,
    page: () => const SystemMessagesScreen(),
    binding: SystemMessagesBinding(),
  ),
  GetPage(
    name: AppRoute.CHATS,
    page: () => const OuterChatsScreen(),
    binding: ChatsBinding(),
  ),
  GetPage(
    name: AppRoute.INNER_CHAT,
    page: () => const ChatScreen(),
    binding: ChatsBinding(),
  ),
  GetPage(
    name: AppRoute.NO_CHATS,
    page: () => const NoChatsScreen(),
    binding: ChatsBinding(),
  ),
  GetPage(
    name: AppRoute.CREATE_ROOM,
    page: () => const CreateRoom(),
    binding: CreateRoomBinding(),
  ),
  GetPage(
    name: AppRoute.PRODUCTS,
    page: () => const ProductScreen(),
    binding: StoreBinding(),
  ),
  GetPage(
    name: AppRoute.WALLET,
    page: () => const WalletScreen(),
    binding: WalletBinding(),
  ),
  GetPage(
    name: AppRoute.CHARGE_SYSTEM,
    page: () => const ChargeScreen(),
    binding: ChargeBinding(),
  ),
  GetPage(
    name: AppRoute.Agency,
    page: () => const AgencyScreen(),
    binding: AgencyBinding(),
  ),
  GetPage(
    name: AppRoute.BUY_COINS,
    page: () => const BuyCoins(),
  ),
  GetPage(
    name: AppRoute.ROOM_SETTINGS,
    page: () => const RoomSettings(),
    // binding: CreateRoomBinding(),
  ),
  GetPage(
    name: AppRoute.SETTINGS,
    page: () => const SettingsScreen(),
    binding: SettingsBinding(),
  ),
  // GetPage(
  //   name: AppRoute.ABOUT,
  //   page: () => const AboutScreen(),
  //   binding: AboutBinding(),
  // ),
  GetPage(
    name: AppRoute.PRIVACY,
    page: () => PrivacyPolicy(),
    binding: AboutBinding(),
  ),
  GetPage(
    name: AppRoute.SERVICE,
    page: () => ServiceTerms(authRepository: sl()),
    binding: AboutBinding(),
  ),

  GetPage(
    name: AppRoute.BAG,
    page: () => const BagScreen(),
    binding: BagBinding(),
  ),
  GetPage(
    name: AppRoute.BlackList,
    page: () => const BlackListScreen(),
    // binding: BagBinding(),
  ),
  GetPage(
    name: AppRoute.MainLevel,
    page: () => const MainLevelScreen(),
    binding: LevelBinding(),
  ),
  GetPage(
    name: AppRoute.AllLevels,
    page: () => const AllLevelsScreen(),
    binding: LevelBinding(),
  ),
  GetPage(
    name: AppRoute.AllLevelPrizes,
    page: () => const AllLevelsPrizesScreen(),
    binding: LevelBinding(),
  ),
  GetPage(
    name: AppRoute.MainHost,
    page: () => const MainHostScreen(),
    binding: MainHostBinding(),
  ),
  GetPage(
    name: AppRoute.HostList,
    page: () => const HostListScreen(),
    binding: HostsListBinding(),
  ),
  GetPage(
    name: AppRoute.InviteHost,
    page: () => const InviteHostScreen(),
    binding: InviteHostBinding(),
  ),
  GetPage(
    name: AppRoute.ShowOrders,
    page: () => const ShowOrdersScreen(),
    binding: ShowOrdersBinding(),
  ),
  GetPage(
    name: AppRoute.VipScreen,
    page: () => const VipScreen(),
    binding: VipBinding(),
  ),
  GetPage(
    name: AppRoute.VisitUser,
    page: () => const VisitUser(),
    binding: VisitProfileBinding(),
  ),
  GetPage(
    name: AppRoute.Trophy,
    page: () => const TrophyMainScreen(),
    binding: TrophyBinding(),
  ),
  GetPage(
    name: AppRoute.ShareRoom,
    page: () => const ShareRoom(),
    binding: DeepLinkBinding(),
  ),
  GetPage(
    name: AppRoute.DIRECT_SUPPORT,
    page: () => const DirectSupportView(),
    binding: DirectSupportBinding(),
  ),
  GetPage(
    name: AppRoute.Security,
    page: () => const SecurityScreen(),
    binding: SecurityBinding(),
  ),
   GetPage(
    name: AppRoute.seatReservation,
    page: () => const SeatReservation(),
    
  ),
   GetPage(
    name: AppRoute.joinInvites,
    page: () => const JoinInvitationsScreen(),
   
  ),
   GetPage(
    name: AppRoute.joinRequsts,
    page: () => const JoinRequestsScreen(),
    
  ),
     GetPage(
    name: AppRoute.posts,
    page: () =>  PostsScreen(),
    
  ),
   GetPage(
    name: AppRoute.addPost,
    page: () =>  const AddPostScreen(),
    
  ),
  GetPage(
    name: AppRoute.systemMessages,
    binding: SystemMessagesBinding(),
    page: () =>  const SystemMessagesScreen(),
    
  ),
    GetPage(
    name: AppRoute.fruitsGame,
    binding: FruitsGameBinding(),
    page: () =>  const FruitsGameScreen(),
    
  ),
  
];
