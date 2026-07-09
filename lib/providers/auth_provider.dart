import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/user_model.dart';

final authProvider = ChangeNotifierProvider<AuthNotifier>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;
  String get role => _user?.role ?? 'user';

  bool login(String email, String password) {
    final user = MockData.users.where((item) => item.email == email).toList();
    if (user.isEmpty) {
      return false;
    }

    final isValid = MockData.credentials[email] == password;
    if (!isValid) {
      return false;
    }

    _user = user.first;
    notifyListeners();
    return true;
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
