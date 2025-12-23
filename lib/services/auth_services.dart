import 'dart:convert';

import 'package:postgrest/src/types.dart';

import '../main.dart';
import '../classes/user.dart';

class AuthServices {

  Future<bool> register(User user) async {
    try {
      await cloud.auth.signUp(
        email: user.gmail,
        password: user.password,
      );

      await cloud.from('User').insert(user);
      return true;
    } catch (e) {
      print("Unexpected error: $e");
      return false;
    }
  }


  Future<PostgrestMap?> signIn(String email, String password) async {
    try {
      final result = await cloud.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (result.user != null) {
        final resp = await cloud.from('User').select('id,roleId').eq('gmail', email).maybeSingle();

        if (resp == null) return null;

        return resp;
        print(resp['id']);
      }
    } catch (e) {
      print('Error during sign-in: $e');
      return null;
    }
    return null;
  }



  Future<User?> userData(int id) async {
    try {
      final resp = await cloud.from('User').select('').eq('id', id).maybeSingle();
      if (resp == null) return null;
      final user = User.fromJson(resp);
      return user;
    } catch (e) {
      print('Error during sign-in: $e');
      return null;
    }
  }

  Future<bool> logOut() async {
    try {
      await cloud.auth.signOut();
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }


  bool isLoggedIn()=>cloud.auth.currentSession!=null;

}