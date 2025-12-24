// import 'dart:io';
// import 'package:get/get.dart';
// import '../../../Config/AppRoutes/route_imports.dart';
// import '../../../Data/data_sources/remote/api_constant.dart';
// import '../../../Data/model/SignInModel/signInModel.dart';

// const String Local_User_Key = 'user';
// const String Local_token_key = 'token';
// const String Local_Welcome_Key = 'welcomeKey';
// const String Local_FcmToken_Key = 'fcmTokenKey';

// /// GetStorage For Save User
// Future<bool> saveUser({required User user}) async {
//   final storage = await ApiConstants.storage;
//   storage.write(Local_User_Key, user);
//   print("saved user ==> $user");
//   return true;
// }

// /// GetStorage For Read user
// // User? getUser() {
// //   final storage = ApiConstants.storage;
// //   final user = storage.read(Local_User_Key);
// //   // print("userData ==> $user");
// //   if (user.runtimeType == User) {
// //     return user != null ? user : null;
// //   } else {
// //     return user != null ? User.fromJson(user) : null;
// //   }
// // }

// User? getUser() {
//   try {
//     final storage = ApiConstants.storage;
//     final userData = storage.read(Local_User_Key);
//     print("userData ==> $userData");

//     if (userData == null) {
//       print("No user data found in storage");
//       return null;
//     }

//     // Assume userData is a Map<String, dynamic> (JSON) from GetStorage
//     if (userData is Map<String, dynamic>) {
//       final user = User.fromJson(userData);
//       if (user.masterId == null) {
//         print("User object has no masterId: $user");
//         return null;
//       }
//       return user;
//     } else {
//       print("Invalid user data format: ${userData.runtimeType}");
//       return null;
//     }
//   } catch (e) {
//     print("❌ Error in getUser: $e");
//     return null;
//   }
// }

// /// GetStorage For Save User
// Future<bool> saveToken({required String token}) async {
//   final storage = await ApiConstants.storage;
//   storage.write(Local_token_key, token);
//   print("saved token ==> $token");
//   return true;
// }

// /// GetStorage For Read user
// String? getToken() {
//   final storage = ApiConstants.storage;
//   final token = storage.read(Local_token_key);
//   print("token ==> $token");
//   if (token.runtimeType == String) {
//     return token != null ? token : null;
//   } else {
//     return token != null ? token : null;
//   }
// }

// /// GetStorage Delete All Storage
// Future<bool> clearAllStorage() async {
//   final storage = await ApiConstants.storage;

//   await storage.erase();
//   return true;
// }


// /// GetStorage For Save remember
// Future<bool> saveRememberMe({required isRemember}) async {
//   final storage = await ApiConstants.storage;
//   storage.write('remember', isRemember);
//   return true;
// }

// /// GetStorage For Read remember
// Future<bool> getRemember() async {
//   final storage = await ApiConstants.storage;
//   bool remember = await storage.read('remember') ?? false;
//   return remember;
// }

// /// GetStorage For Remove user
// removeUser() async {
//   final storage = await ApiConstants.storage;
//   ApiConstants.userData = null;
//   await storage.remove(Local_User_Key);
//   await removeToken();
//   sleep(Duration(seconds: 1),);
//   Get.offAllNamed(AppRoutes.signin);
//   // return true;
// }

// /// GetStorage For Remove user
// Future<bool> removeToken() async {
//   final storage = await ApiConstants.storage;
//   await storage.remove(Local_token_key);
//   return true;
// }

// /// GetStorage For Save Welcome
// Future<bool?> saveWelcome({required isWelcome}) async {
//   final storage = await ApiConstants.storage;
//   storage.write(Local_Welcome_Key, isWelcome);
//   return true;
// }

// /// GetStorage For Read Welcome
// Future<bool?> getWelcome() async {
//   final storage = await ApiConstants.storage;
//   final welcomeKey = storage.read(Local_Welcome_Key) ?? false;
//   return welcomeKey;
// }
