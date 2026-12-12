import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sohbet/modeller/sohbet/grup_sohbeti.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/ses_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/dosya_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/resim_icerigi.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/metin_icerigi.dart';
import 'package:sohbet/saglayicilar/bolum_saglayici.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/sohbet/sohbet.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/icerik.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/mesaj.dart';
import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:sohbet/ekranlar/sohbet/birebir_sohbet_ekrani.dart';

class ChatsList extends StatelessWidget {
  final String section;

  const ChatsList({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final ChatProvider chatProvider = Provider.of<ChatProvider>(context);
    final List<Chat> chats = chatProvider.chatsBySection(section)..sort();

    return chats.isEmpty
        ? Center(child: Text("${section == 'All' ? 'Henüz sohbet yok' : '$section bölümünde henüz sohbet yok'}"))
        : ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              Chat chat = chats[index];
              Message? lastMessage = chat.messages.isNotEmpty ? chat.messages.last : null;
              String time = lastMessage?.time != null
                  ? DateFormat("jm").format(lastMessage!.time!)
                  : "";

              return Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(30.0),
                  focusColor: Theme.of(context).listTileTheme.selectedTileColor,
                  onTap: () {
                    chatProvider.readChat(chat.chatName);
                    Navigator.of(context, rootNavigator: false)
                        .pushNamed(
                          SingleChatScreen.routeName,
                          arguments: chat.chatName,
                        )
                        .then((_) => chatProvider.currentChat = "");
                  },
                  onLongPress: () async {
                    final List<String>? selectedSections = await _selectSectionsDialog(context, chat);
                    if (selectedSections != null) chatProvider.updateSelectedSections(chat, selectedSections);
                  },
                  child: ListTile(
                    leading: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.chat_bubble),
                        Positioned(
                          top: -10,
                          left: -10,
                          child: CircleAvatar(
                            maxRadius: 10.0,
                            backgroundColor:
                                Theme.of(context).colorScheme.secondary,
                            child: Text(
                              "${chat.toRead}",
                              style: const TextStyle(color: Colors.black),
                            ),
                          ),
                        )
                      ],
                    ),
                    title: Text(
                      chat.chatName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: getLastMessageContent(lastMessage, chat is GroupChat),
                    trailing: Text(time),
                  ),
                ),
              );
            },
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

  Future<List<String>?> _selectSectionsDialog(BuildContext context, Chat chat) async {
    Size screenSize = MediaQuery.of(context).size;
    List<String> sections = Provider.of<SectionsProvider>(context, listen: false)
            .sections
            .where((section) => section != "All")
            .toList();
    List<String> selectedSections = List.of(chat.sections)
        .where((section) => section != "All")
        .toList();

    return await showDialog<List<String>>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            contentPadding: const EdgeInsets.all(16.0),
            title: Text("${chat.chatName} için bölüm seç"),
            content: sections.isEmpty
                ? const Center(
                    child: Text("Henüz bölüm yok"),
                  )
                : SizedBox(
                    width: screenSize.width * 0.9,
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: sections.length,
                      separatorBuilder: (context, index) => const Divider(),
                      itemBuilder: (context, index) {
                        String section = sections[index];
                        return CheckboxListTile(
                          value: selectedSections.contains(section),
                          onChanged: (bool? value) {
                            if (value == null) return;
                            setState(() =>
                                value && !selectedSections.contains(section)
                                    ? selectedSections.add(section)
                                    : selectedSections.remove(section));
                          },
                          title: Text(section),
                        );
                      },
                    ),
                  ),
            actions: <Widget>[
              TextButton(
                  child: const Text('İptal'),
                  onPressed: () => Navigator.of(context).pop()),
              TextButton(
                  child: const Text('Kaydet'),
                  onPressed: () => Navigator.of(context).pop(selectedSections))
            ],
          ),
        );
      },
    );
  }
}
