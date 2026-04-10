import 'dart:convert';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:get_storage/get_storage.dart' show GetStorage;

class LocalStorageService {
  static final instance = LocalStorageService._();
  factory LocalStorageService() => instance;
  LocalStorageService._();

  final storage = GetStorage();
  void setString(String key, String value) {
    storage.write(key, value);
  }

  void setBool(String key, bool value) {
    storage.write(key, value);
  }

  String? getString(String key) {
    return storage.read(key);
  }

  void remove(String key) {
    storage.remove(key);
  }

  void clear() {
    // Explicitly target keys for immediate synchronous removal from memory
    remove('accessToken');
    remove('refreshToken');
    remove('user');
    storage.erase();
  }

  UserModel? getUser() {
    final jsonString = storage.read('user');
    if (jsonString != null) {
      final Map<String, dynamic> json = jsonDecode(jsonString);
      return UserModel.fromJson(json);
    }
    return null;
  }
  // code for hassam
  // UserModel getUser() {
  //   return sl<UserStore>().state;
  // }

  int getMessagesCount() {
    final string = getString("messagesCount");
    if (string != null) {
      final count = string.isNotEmpty ? int.tryParse(string)! : 0;
      return count;
    }
    return 0;
  }

  String getBearerToken() {
    final accessToken = storage.read('accessToken');
    return accessToken != null ? '$accessToken' : '';
  }

  String getRefreshToken() {
    final refreshToken = storage.read('refreshToken');
    return refreshToken != null ? '$refreshToken' : '';
  }

  bool getIsRemember() {
    final isRemember = storage.read('isRemember');
    return isRemember ?? false;
  }

  String? getRememberedEmail() {
    return getString('rememberedEmail');
  }

  String? getRememberedPassword() {
    return getString('rememberedPassword');
  }

  void setRememberedEmail(String email) {
    setString('rememberedEmail', email);
  }

  void setRememberedPassword(String password) {
    setString('rememberedPassword', password);
  }

  void clearRememberedCredentials() {
    remove('rememberedEmail');
    remove('rememberedPassword');
  }

  //third party
  String getSignatureToken() {
    final signatureToken = storage.read('signatureToken');
    return signatureToken != null ? '$signatureToken' : '';
  }

  //set
  Future<void> setUser(UserModel user) async {
    final jsonString = jsonEncode(user.toLocalJson());
    await storage.write('user', jsonString);
  }

  Future<void> setBearerToken(String accessToken) async {
    await storage.write('accessToken', accessToken);
  }

  Future<void> setRefreshToken(String refreshToken) async {
    await storage.write('refreshToken', refreshToken);
  }

  void setMessagesCount(int count) {
    setString("messagesCount", count.toString());
  }

  void setRemember(bool isRemember) {
    setBool("isRemember", isRemember);
  }

  //third party
  Future<void> setSignatureToken(String signatureToken) async {
    await storage.write('signatureToken', signatureToken);
  }

  //Clear Data
  Future<void> clearAllData() async {
    try {
      await storage.erase();
      AppLogger.success("Local data cleared successfully!");
    } catch (e) {
      AppLogger.error("Error clearing local data: $e");
    }
  }
}
