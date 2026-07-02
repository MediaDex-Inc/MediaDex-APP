

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediadex_app/features/Auth/auth_service.dart';
import 'package:mediadex_app/features/Auth/models/auth.dart';
import 'package:mediadex_app/main.dart';

final authProvider = NotifierProvider<AuthManager, Auth>(AuthManager.new);

class AuthManager extends Notifier<Auth> {

  @override
  Auth build() {
    throw Exception("pas encore impl");
    // return Auth();
  }

  Future<Auth> connection(String email, String password, String username) async {
    try {
      return await login(email, password, username);
    } catch (e) {
      // TODO handle error
      // Navigator.push('/error');
      print(e);
      throw Exception(e);
    }
  }

  Future<Auth> createAccount(String email, String password, String username) async {
    try {
      return await register(email, password, username);
    } catch (e) {
      // TODO handle error
      // Navigator.push(error(e));
      print(e);
      throw Exception(e);
    }
  }
}