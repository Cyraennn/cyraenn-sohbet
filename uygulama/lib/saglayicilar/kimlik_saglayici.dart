import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sohbet/servisler/http_istemcisi.dart';

import 'package:sohbet/sabitler.dart';
import 'package:sohbet/modeller/kimlik/kimlik_istegi.dart';
import 'package:sohbet/modeller/kimlik/kimlik_kullanici.dart';
import 'package:sohbet/modeller/sohbet/grup_sohbeti.dart';
import 'package:sohbet/servisler/isar_servisi.dart';
import 'package:sohbet/modeller/arkadas.dart';

class AuthProvider with ChangeNotifier {
  AuthUser? authUser;

  bool get isAuth => authUser != null;

  Future<bool> tryAutoLogin() async {
    authUser = await IsarService.instance.getLoggedUser();
    if (authUser == null) return false;

    authUser!.friends = (await HttpRequester.get(
      URL_FRIENDS_LIST,
      authUser!.token,
    ) as List)
        .map((user) => Friend.fromJson(user))
        .toList();
    
    authUser!.groupChats = (await HttpRequester.get(
      URL_GROUPS_LIST,
      authUser!.token,
    ) as List)
        .map((group) => GroupChat.fromJson(group, authUser!.isarId))
        .toList();

    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    await IsarService.instance.delete<AuthUser>(authUser!.isarId);
    authUser = null;

    notifyListeners();
  }

  Future<void> authenticate(AuthRequest authRequest) async {
    Map<String, dynamic> data = await HttpRequester.post(
      authRequest.toMap(),
      authRequest.isLogin ? URL_AUTH_SIGN_IN : URL_AUTH_SIGN_UP,
    );

    authUser = AuthUser.fromMap(data);
    IsarService.instance.insertOrUpdate<AuthUser>(authUser!);

    notifyListeners();
  }

}
