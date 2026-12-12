import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/profil_ikonu.dart';
import 'package:sohbet/ekranlar/sohbet/birebir_sohbet_ekrani.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';

class ActiveUsers extends StatelessWidget {
  final Size screenSize;

  const ActiveUsers(this.screenSize, {super.key});

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);
    final usersProvider = Provider.of<UsersProvider>(context);
    final activeUsers = usersProvider.onlineUsers;
    
    return Container(
      margin: const EdgeInsets.only(left: 30.0, top: 5),
      height: screenSize.height * 0.12,
      alignment: Alignment.centerLeft,
      child: activeUsers.isEmpty
          ? Text(
              "Aktif kullanıcı yok",
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: Colors.grey[300],
              ),
            )
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: activeUsers.length,
              itemBuilder: (context, index) {
                final user = activeUsers[index];
                return GestureDetector(
                  onTap: () {
                    chatProvider.readChat(user.username);
                    Navigator.of(context, rootNavigator: false)
                        .pushNamed(
                          SingleChatScreen.routeName,
                          arguments: user.username,
                        )
                        .then((_) => chatProvider.currentChat = "");
                  },
                  child: ProfileIcon(user: user),
                );
              },
            ),
    );
  }
}
