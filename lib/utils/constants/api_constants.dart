import 'package:your_gate/utils/dio/dio_client.dart';
import 'package:your_gate/utils/local_storage/storage_utility.dart';
import 'package:dio/dio.dart';

/// live URL
String appApiBaseUrl = "https://appapi.bigbangcrackers.com/api/";

/// test mode base url
// String appApiBaseUrl = 'https://crackers-app-two.vercel.app/api/';
String appImageBaseUrl = '';

/// keys and value
String authTokenKey = 'AUTH_TOKEN';
String userIdKey = 'USER_ID';
String userCartKey = "USER_CART";
String userWishlistKey = "USER_WISHLIST";
String profileStatusKey = 'PROFILE_STATUS';
String isFirstTimeOnboardKey = 'FIRST_TIME_ONBOARD';
String isOpted = "IS_OPTED";

String? authToken;
String? userId;
String? profileStatus;

/// single tone instance
StorageService storageService = StorageService();
NetworkClient networkClient = NetworkClient();
Dio dio = Dio();