import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveUserData(String token, String name) async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.setString('token', token);
  await sharedPreferences.setString('name', name);
}

Future<void> saveOnBoardStatus(String status) async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.setString('onBoardStatus', status);
}

Future<void> saveLanguage(String lang) async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.setString('lang', lang);
}

Future<void> removeUserData() async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.remove('token');
  await sharedPreferences.remove('name');
}

Future<void> saveFcmTOKEN(String fcmToken) async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.setString('fcmToken', fcmToken);
}
