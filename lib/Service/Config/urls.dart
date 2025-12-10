// ignore_for_file: constant_identifier_names

import 'package:alma_chat/Service/Config/server.dart';

const String server_url = 'http://199.192.16.129:8080';
const String livekit_server=  'http://199.192.16.129:7880';//"http://livekit.socket.alma-chat.com/"

const String API_URL = isDebug
    ? 'https://test.alma-chat.com/api'
    : 'https://back.alma-chat.com/api';
const String STORAGE_URL = isDebug
    ? 'https://test.alma-chat.com/storage/'
    : 'https://back.alma-chat.com/storage/';

const String COUNTRIES = '$API_URL/countries';

const String unreadMessagesCountApi = '$API_URL/user/unread-messages-count';

const String loginApi = '$API_URL/login';

const String signupApi = '$API_URL/register';

const String roomsApi = '$API_URL/rooms?type=live';

const String requestmicApi = '$API_URL/room-mic-requests';

const String logoutApi = '$API_URL/logout';

const String refreshApi = '$API_URL/auth/refresh';

const String userApi = '$API_URL/users';

const String roomTypesApi = '$API_URL/types';

const String deleteRoomApi = '$API_URL/rooms/';

const String getMyRoomApi = '$API_URL/rooms/me';

const String getFollowingRoomsApi = '$API_URL/rooms?type=following';

const String getRoomsByCountryIdApi = '$API_URL/rooms?type=live&country=';

const String createRoomApi = '$API_URL/rooms';

const String followersUserApi = '$API_URL/followers';

const String getFollowsUserApi = '$API_URL/followees';

const String getVisitorsApi = '$API_URL/visitors';

const String roomFollowApi = '$API_URL/rooms/follow';

const String getMyFollowedRoomIdApi = '$API_URL/followed/rooms';

const String getCountryStatisticsApi = '$API_URL/countries/statistics';

const String resetPasswordApi = '$API_URL/reset_password';

const String getAboutApi = '$API_URL/settings';

const String blackListApi = '$API_URL/blacklist';

const String buyProductApi = '$API_URL/orders';

const String searchByIdApi = '$API_URL/users/search?UID=';

const String getNotificationsApi = '$API_URL/all/notifications';

const String readNotificationsApi = '$API_URL/read/notificatioins';

const String diamondsConvertApi = '$API_URL/diamonds/convert';

const String getRoomByUidApi = '$API_URL/room/search?id=';

const String chargeCoinsApi = '$API_URL/charge/coins';

const String sendProductFromBagApi = '$API_URL/send/product';

const String wearProductFromBagApi = '$API_URL/product/active';

const String unActiveProductFromBagApi = '$API_URL/product/unactive';

const String getListOfAgenciesApi = '$API_URL/agencies';

const String getHostparticipation = '$API_URL/host-participation';
const String getAgencyDetails = '$API_URL/agency-host';

const String getSearchAgency = '$API_URL/agencies/search';

const String getMyInvitesApi = '$API_URL/agencies/invites/me';
const String getSubscriptionApi = '$API_URL/room-lock-subscriptions';
const String subscriptionApi = '$API_URL/room-lock-subscribe';
const String getMyRequestsApi = '$API_URL/agencies/requests/me';
const String sendInviteToUserApi = '$API_URL/agencies/invites/';

const String sendRequestToAgencyApi = '$API_URL/agencies/requests/';

const String getRequestsForAgencyAdminApi = '$API_URL/agency-requests';

const String declineRequestForAgencyAdminApi = '$API_URL/agency-requests-deny';

const String removeHostForAgencyAdminApi = '$API_URL/agency-hosts';

const String getUserSettingsApi = '$API_URL/user/settings?user_id=';

const String getUserGiftsApi = '$API_URL/user-gifts/';

const String getChargingAmountApi = '$API_URL/charge-amounts';

const String fetchProductsApi = '$API_URL/products?category=';

const String fetchProductsByTypeApi = '$API_URL/products?type=';

const String fetchStoreCategoriesApi = '$API_URL/categories';

const String getRoomGiftsCategoriesApi = '$API_URL/room-gifts/categories';

const String getRoomGiftsApi = '$API_URL/room-gifts?category=';

const String postRoomImagePathApi = '$API_URL/send-image';

const String getPrivateChatApi = '$API_URL/chats';

const String getSocialLogin = '$API_URL/social-login';

const String unLinkSocialAccount = '$API_URL/unlink';

const String getBagProducts = '$API_URL/bag?type=';

const String getTopRoomsTrophy = '$API_URL/top-rooms-list';

const String getTopBeautyTrophy = '$API_URL/beauty-list';

const String getTopHeroesTrophy = '$API_URL/heroes-list';
const String getDailyPrize = '$API_URL/daily-user-login';
const String getDailyCheck = '$API_URL/daily-check';
const String musicUrl = '$API_URL/music';
const String getRoomBlackListUrl = '$API_URL/room-blacklist';
const String getRoomAdminsUrl = '$API_URL/room-admins';
const String attractionLevelsUrl = '$API_URL/attraction-levels';
const String hostingAgenciesUrl = '$API_URL/agency-hosts';
const String hostDetailsUrl = '$API_URL/host';
const String getAddsBannerUrl = '$API_URL/banners';
const String getHostsRecordsUrl = '$API_URL/agency-records';
const String getRoomTransactions = '$API_URL/room-log';
const String getBannarImage = '$API_URL/splash';
const String getUserMetricsUrl = '$API_URL/user-metrics';
const String markAllAsReadUrl = '$API_URL/chat/mark-read';
const String getPrivilegesUrl = '$API_URL/vip/privileges';
const String supportChatMessagesUrl = '$API_URL/support-chats/messages';
const String createPaymentUrl = '$API_URL/payment';
const String postsApi = '$API_URL/posts';

const String commentsApi = '$API_URL/comments';
const String topPostsApi = '$API_URL/posts/topPosts?posts_count=10';
abstract class Constants {
  static const String langKey = 'lang';
  static const String userId = 'id';
  static const String refreshToken = 'refresh';
  static const String accessToken = 'access';
  static const String rememberTokenKey = 'remember-token';
  static const String userKey = 'user';
  static const String themeKey = 'theme';
  static const String roomsKey = 'rooms';
  static const String countryKey = 'country';
}
