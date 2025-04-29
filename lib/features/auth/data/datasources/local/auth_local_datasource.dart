import '../../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> clear();
  Future<UserModel> getUser();
  Future<void> cacheUser(UserModel user);
  Future<void> cacheToken(String token);
  Future<String> getToken();
}
