// ignore_for_file: constant_identifier_names

import 'package:flutter/foundation.dart';

const PORT = 8000;
// cyraenn: orijinal geliştiricinin yerel ağ adresi kaldırıldı. Adres derlerken verilir:
//   flutter run --dart-define=SUNUCU_ADRESI=http://192.168.1.20:8000
// Varsayılan 10.0.2.2 = Android emülatöründen bilgisayarın localhost'u.
const SERVER_URL = String.fromEnvironment(
  'SUNUCU_ADRESI',
  defaultValue: kDebugMode ? "http://10.0.2.2:$PORT" : "https://SUNUCU_ADRESINIZ",
);

// AUTH
const URL_AUTH_SIGN_UP = "$SERVER_URL/api/auth/register";
const URL_AUTH_SIGN_IN = "$SERVER_URL/api/auth/login";
const URL_AUTH_REFRESH_TOKEN = "$SERVER_URL/api/auth/refreshToken";

// LOCATION
const URL_UPDATE_LOCATION = "$SERVER_URL/api/location/update?lat={}&long={}";

// STEPS
const URL_UPDATE_STEPS = "$SERVER_URL/api/steps/update?steps={}";
const URL_WEEKLY_STEPS = "$SERVER_URL/api/steps/weeklyCharts";

// RANKING
const URL_DAILY_RANKING = "$SERVER_URL/api/ranking/daily";
const URL_WEEKLY_RANKING = "$SERVER_URL/api/ranking/weekly";

// FRIENDS
const URL_FRIENDS_LIST = "$SERVER_URL/api/friends/list";
const URL_REMOVE_FRIEND = "$SERVER_URL/api/friends/{}";
const URL_FRIENDS_SUGGESTED = "$SERVER_URL/api/friends/suggested?page={}&per_page={}";
const URL_FRIENDS_SEARCH = "$SERVER_URL/api/friends/searchNewFriends?query={}";
const URL_FRIENDS_CONTACTS = "$SERVER_URL/api/friends/contacts?numbers={}";

// REQUESTS
const URL_REQUESTS_LIST = "$SERVER_URL/api/requests/list?sended={}";
const URL_ADD_REQUEST = "$SERVER_URL/api/requests/{}/send";
const URL_ACCEPT_REQUEST = "$SERVER_URL/api/requests/{}/accept";
const URL_REMOVE_REQUEST = "$SERVER_URL/api/requests/{}";

// GROUPS
const URL_CREATE_GROUP = "$SERVER_URL/api/groups/create";
const URL_GROUPS_LIST = "$SERVER_URL/api/groups/list";
const URL_GROUP_DELETE = "$SERVER_URL/api/groups/{}";
const URL_GROUP_ADD = "$SERVER_URL/api/groups/{}/add";
const URL_GROUP_REMOVE = "$SERVER_URL/api/groups/{}/remove";
const URL_LEAVE_GROUP = "$SERVER_URL/api/groups/{}/leave";


// FILE
const MAX_FILE_SIZE = 950000;

// SHARE LINK
// cyraenn: orijinal geliştiricilerin APK linki yerine kendi linkinizi verin:
//   --dart-define=INDIRME_LINKI=https://...
const DOWNLOAD_LINK = String.fromEnvironment('INDIRME_LINKI');