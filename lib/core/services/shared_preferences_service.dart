
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task10/core/const/constant_data.dart';
import 'package:task10/core/services/api_constants.dart';


class SharedPreferencesService {
  static late SharedPreferences sharedPreferences;

  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
    if (await getStringValue(PrefKey.token) != null){
      ConstantData.userToken = (await getStringValue(PrefKey.token))!;
    }
  }

  static Future<void> saveStringValue(
    String key,
    String value,
  ) async {
    await sharedPreferences.setString(key, value);
  }

  static String? getStringValue(String key) {
    return sharedPreferences.getString(key);
  }

  static Future<void> removeData(String key) async {
    await sharedPreferences.remove(key);
  }

  static Future<void> saveTokenUser(String token) async {
    await saveStringValue(PrefKey.token, token);
  }

  static String? getTokenUser() {
    return getStringValue(PrefKey.token);
  }

  static Future<void> removeTokenUser() async {
    await removeData(PrefKey.token);
  }

  static Future<void> removeAllData() async {
    await sharedPreferences.clear();
  }
}
