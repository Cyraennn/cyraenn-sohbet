import 'package:isar_community/isar.dart';
import 'package:sohbet/modeller/kullanici.dart';

import 'package:sohbet/servisler/ozet_servisi.dart';
import 'package:sohbet/modeller/sohbet/grup_sohbeti.dart';
import 'package:sohbet/modeller/arkadas.dart';

part 'kimlik_kullanici.g.dart';

@collection
class AuthUser extends User {
  final String token;
  @ignore
  List<Friend> friends = [];
  @ignore
  List<GroupChat> groupChats = [];
  bool isLogged = true;

  Id get isarId => fastHash(id);

  AuthUser(this.token, String id, String username,
      String imageUrl, String email, String phoneNumber)
      : super(id, username, imageUrl, email, phoneNumber);

  AuthUser.fromMap(Map<String, dynamic> map)
      : token = map["token"],
        friends =
            (map["friends"] as List).map((e) => Friend.fromJson(e)).toList(),
        groupChats =
            (map["groups"] as List).map((e) => GroupChat.fromJson(e, fastHash(map["id"]))).toList(),
        super(
          map["id"],
          map["username"],
          map["imageUrl"],
          map["email"],
          map["phoneNumber"],
        );
}
