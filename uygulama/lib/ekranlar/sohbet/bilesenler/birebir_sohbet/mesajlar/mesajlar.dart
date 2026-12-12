import 'package:flutter/material.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/ses_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/icerik.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/resim_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/metin_icerigi.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/birebir_sohbet/mesajlar/resim_mesaji.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/kimlik/kimlik_kullanici.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/dosya_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/mesaj.dart';
import 'package:sohbet/saglayicilar/kimlik_saglayici.dart';
import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/birebir_sohbet/mesajlar/sesli_mesaj_oynatici.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/birebir_sohbet/mesajlar/dosya_mesaji.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/birebir_sohbet/mesajlar/mesaj_balonu.dart';

class Messages extends StatefulWidget {
  final String chatName;

  const Messages(this.chatName, {super.key});

  @override
  MessagesState createState() => MessagesState();
}

class MessagesState extends State<Messages> with AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  late final AuthUser authUser;

  _scrollToBottom() {
    _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    Future.delayed(const Duration(milliseconds: 500), () {
      _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    });
  }

  @override
  void initState() {
    super.initState();
    authUser = Provider.of<AuthProvider>(context, listen: false).authUser!;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

    final usersProvider = Provider.of<UsersProvider>(context, listen: false);
    final chatProvider = Provider.of<ChatProvider>(context);
    final messages = chatProvider.messages(widget.chatName);

    return ListView.separated(
      controller: _scrollController,
      itemCount: messages.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final message = messages[index];
        final isMe = authUser.username == message.sender;

        Widget messageWidget = _buildChildMessageWidget(message, isMe);

        return MessageBubble(
          message: message,
          isMe: isMe,
          imageUrl: isMe
              ? authUser.imageUrl
              : usersProvider.getUser(message.sender!)!.imageUrl,
          key: ValueKey(message.id),
          messageWidget: messageWidget,
        );
      },
    );
  }

  Widget _buildChildMessageWidget(Message<Content> message, bool isMe) {
    switch (message.content.runtimeType) {
      case const (TextContent):
        return Text(
          message.content!.get(),
          textAlign: TextAlign.justify,
        );
      case const (AudioContent):
        return AudioMessagePlayer(
          audio: message.content as AudioContent,
          key: ValueKey(message.id),
        );
      case const (ImageContent):
        return ImageMessage(image: message.content as ImageContent);
      case const (FileContent):
        return FileMessage(file: message.content as FileContent, sender: message.sender!);
      default:
        throw UnsupportedError(
          "Desteklenmeyen mesaj türü: ${message.content.runtimeType}",
        );
    }
  }

  @override
  bool get wantKeepAlive => true;
}
