import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class ProfileRepository {
  static const _profileKeyPrefix = 'profile_';
  static const _usersKey = 'registered_users';

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        '$_profileKeyPrefix${profile.email}', profile.toJsonString());
  }

  Future<UserProfile?> getProfile(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('$_profileKeyPrefix$email');
    if (data == null) return null;
    return UserProfile.fromJsonString(data);
  }

  Future<bool> registerUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_usersKey) ?? [];
    if (users.contains(email)) return false;
    users.add(email);
    await prefs.setStringList(_usersKey, users);
    await prefs.setString('pwd_$email', password);
    await saveProfile(UserProfile(email: email));
    return true;
  }

  Future<bool> authenticateUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final storedPwd = prefs.getString('pwd_$email');
    return storedPwd != null && storedPwd == password;
  }

  Future<void> saveSession(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('session_email', email);
  }

  Future<String?> getSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('session_email');
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('session_email');
  }
}
