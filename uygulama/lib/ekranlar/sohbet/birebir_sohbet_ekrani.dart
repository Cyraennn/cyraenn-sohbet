import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:flutter/material.dart';
import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/sohbet/sohbet.dart';
import 'package:sohbet/modeller/sohbet/grup_sohbeti.dart';
import 'package:sohbet/modeller/kullanici.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/grup_ikonu.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/birebir_sohbet/mesajlar/mesajlar.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/birebir_sohbet/mesaj_gonder.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/profil_ikonu.dart';

class SingleChatScreen extends StatefulWidget {
  static const routeName = "/chatScreen";
  final String chatName;

  const SingleChatScreen(this.chatName, {super.key});

  @override
  SingleChatScreenState createState() => SingleChatScreenState();
}

class SingleChatScreenState extends State<SingleChatScreen> {
  @override
  Widget build(BuildContext context) {
    ChatProvider chatProvider =
        Provider.of<ChatProvider>(context, listen: false)
          ..currentChat = widget.chatName;
    Chat chat = chatProvider.chatByName(widget.chatName);

    User? user = Provider.of<UsersProvider>(context).getUser(widget.chatName);

    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            Theme.of(context).colorScheme.secondary.withOpacity(0.6),
        title: Text(
          widget.chatName,
          style:
              const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          Container(
            padding: const EdgeInsets.all(5.0),
            margin: const EdgeInsets.only(right: 10.0),
            child: chat is GroupChat
                ? GroupIcon(chat: chat)
                : ProfileIcon(user: user!),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Messages(widget.chatName),
            ),
          ),
          if (chat.canChat) SendMessage(widget.chatName),
        ],
      ),
    );
  }
}
