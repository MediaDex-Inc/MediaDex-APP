import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediadex_app/features/Auth/auth_service.dart';
import 'package:mediadex_app/features/Auth/models/auth.dart';

final authProvider = NotifierProvider<AuthManager, Auth>(AuthManager.new);

class AuthManager extends Notifier<Auth> {

  @override
  Auth build() {
    throw Exception();
    // return Auth();
  }

  Future<Auth?> connection(String email, String password, String username) async {
    try {
      return await login(email, password, username);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<Auth> createAccount(String email, String password, String username) async {
    try {
      return await register(email, password, username);
    } catch (e) {
      throw Exception(e);
    }
  }
}