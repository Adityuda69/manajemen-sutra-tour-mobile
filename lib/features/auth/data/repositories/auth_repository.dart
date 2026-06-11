import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

const _keyUser = 'logged_user';

// Mock credentials
const _mockUsers = [
  {
    'id': '1',
    'name': 'Owner Sutra Tour',
    'email': 'owner@sutratour.com',
    'password': 'password123',
    'role': 'owner',
  },
  {
    'id': '2',
    'name': 'Admin Sutra Tour',
    'email': 'admin@sutratour.com',
    'password': 'password123',
    'role': 'admin',
  },
];

class AuthRepository {
  const AuthRepository(this._prefs);

  final SharedPreferences _prefs;

  /// Login dengan email & password. Melempar [Exception] jika gagal.
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800)); // simulasi network

    final match = _mockUsers.where(
      (u) => u['email'] == email && u['password'] == password,
    );

    if (match.isEmpty) {
      throw Exception('Email atau password salah');
    }

    final data = match.first;
    final user = UserModel(
      id: data['id']!,
      name: data['name']!,
      email: data['email']!,
      role: data['role']!,
    );

    await _prefs.setString(_keyUser, jsonEncode(user.toJson()));
    return user;
  }

  Future<void> logout() async {
    await _prefs.remove(_keyUser);
  }

  UserModel? getLoggedUser() {
    final raw = _prefs.getString(_keyUser);
    if (raw == null) return null;
    return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  bool get isLoggedIn => _prefs.containsKey(_keyUser);
}
