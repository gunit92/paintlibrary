import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:paint_lib/provider/token_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthState extends ChangeNotifier {
  bool isAuthenticated = false;
  String? userType;
  String? userId;
  AuthState() {
    _loadAuthState();
  }
  Future<void> _loadAuthState() async {
    final prefs = await SharedPreferences.getInstance();
    isAuthenticated = prefs.getBool('isAuthenticated') ?? false;
    userType = prefs.getString('user_type');
    userId = prefs.getString('user_id');
    notifyListeners();
  }

  Future<void> setUserType(String type) async {
    userType = type;
    notifyListeners();
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('user_type', type);
  }

  Future<void> setUserId(String id) async {
    userId = id;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', id);
  }

  Future<void> signIn(String type) async {
    print("TYPE OF THE USER ------->>>>> $type");
    isAuthenticated = true;
    userType = type;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isAuthenticated', true);
    await prefs.setString('user_type', type);
  }

  Future<void> signOut() async {
    isAuthenticated = false;
    userType = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    TokenProvider().removeToken();
    await prefs.setBool('isAuthenticated', false);
    await prefs.setString('user_type', '');
    await prefs.setString('user_id', '');
    prefs.remove("user_type");
    prefs.remove("isAuthenticated");
    prefs.remove("user_id");
  }
}

final authStateProvider = ChangeNotifierProvider<AuthState>((ref) {
  return AuthState();
});
