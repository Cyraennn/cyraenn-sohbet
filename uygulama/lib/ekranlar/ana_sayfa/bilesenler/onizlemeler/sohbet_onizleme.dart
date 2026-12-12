import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/sohbet/sohbet.dart';
import 'package:sohbet/modeller/sohbet/grup_sohbeti.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/ses_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/icerik.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/dosya_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/resim_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/metin_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/mesaj.dart';
import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';
import 'package:sohbet/saglayicilar/gezinme_bildirici.dart';

class PreviewChats extends StatefulWidget {
  const PreviewChats({super.key});

  @override
  State<PreviewChats> createState() => _PreviewChatsState();
}

class _PreviewChatsState extends State<PreviewChats> {
  @override
  Widget build(BuildContext context) {
    final UsersProvider usersProvider = Provider.of<UsersProvider>(context);

    final ChatProvider chatProvider = Provider.of<ChatProvider>(context);
    final List<Chat> chats = chatProvider.chatsBySection("All")..sort();

    NavbarNotifier navbarNotifier = Provider.of<NavbarNotifier>(context, listen: false);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Son Sohbetler',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const Divider(thickness: 1),
          if (chats.isEmpty)
            const Expanded(
              child: Center(
                child: Text('Henüz sohbet yok', style: TextStyle(fontSize: 20)),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: chats.length > 3 ? 3 : chats.length,
                separatorBuilder: (context, index) =>
                    index == 2 ? Container() : const Divider(thickness: 1),
                itemBuilder: (context, index) {
                  Chat chat = chats[index];
                  Message? lastMessage =
                      chat.messages.isNotEmpty ? chat.messages.last : null;
                  String time = lastMessage?.time != null
                      ? DateFormat("jm").format(lastMessage!.time!)
                      : "";
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: chat is GroupChat
                          ? const AssetImage('assets/images/group_icon.png')
                              as ImageProvider
                          : NetworkImage(
                              usersProvider.getUser(chat.chatName)!.imageUrl),
                    ),
                    title: Text(chat.chatName),
                    subtitle:
                        getLastMessageContent(lastMessage, chat is GroupChat),
                    trailing: Text(time),
                  );
                },
              ),
            ),
          if (chats.isNotEmpty) ...[
            const Divider(thickness: 1),
            TextButton(
              onPressed: () => navbarNotifier.changePage(Pages.chatsScreen),
              child: const Text('Sohbetleri gör'),
            ),
          ],
        ],
      ),
    );
  }

  Widget getLastMessageContent(Message? lastMessage, bool isGroupChat) {
    textWidget(message) => Text(
          message,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        );

    if (lastMessage == null || lastMessage.content == null) return textWidget("Mesaj yok");

    Content content = lastMessage.content!;

    if (content is TextContent) return textWidget(content.get());

    IconData? icon;
    String message = "";

    if (content is AudioContent) {
      message = "Sesli mesaj";
      icon = Icons.music_note;
    }
    if (content is FileContent) {
      message = "Dosya";
      icon = Icons.file_copy;
    }
    if (content is ImageContent) {
      message = "Fotoğraf";
      icon = Icons.image;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (isGroupChat && lastMessage.sender != null)
          Text("${lastMessage.sender}: "),
        if (icon != null) Icon(icon, size: 16),
        textWidget(message),
      ],
    );
  }
}
