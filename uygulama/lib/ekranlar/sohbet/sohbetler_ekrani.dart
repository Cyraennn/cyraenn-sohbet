import 'package:flutter/material.dart';
import 'package:sohbet/modeller/sohbet/grup_sohbeti.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/mesaj.dart';
import 'package:sohbet/ekranlar/sohbet/mesaj_ilet_ekrani.dart';
import 'package:sohbet/ekranlar/sohbet/grup_bilgisi_ekrani.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:sohbet/saglayicilar/gezinme_bildirici.dart';
import 'package:sohbet/servisler/bildirim_servisi.dart';
import 'package:sohbet/parcalar/gecisli_arka_plan.dart';
import 'package:sohbet/parcalar/ust_cubuk.dart';
import 'package:sohbet/ekranlar/sohbet/grup_ekle_ekrani.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/aktif_kullanicilar.dart';
import 'package:sohbet/ekranlar/sohbet/bilesenler/bolum_sayfasi.dart';
import 'package:sohbet/ekranlar/sohbet/birebir_sohbet_ekrani.dart';

class ChatsScreen extends StatefulWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  const ChatsScreen({required this.navigatorKey, super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> with AutomaticKeepAliveClientMixin {

  void _listenForNotifications(BuildContext context) {
    ChatProvider chatProvider = Provider.of<ChatProvider>(context, listen: false);

    NotificationService.instance.didReceiveLocalNotificationStream.stream
        .listen((event) {
          NotificationService.instance.clearAllNotification();

          Provider.of<NavbarNotifier>(context, listen: false).changePage(Pages.chatsScreen);
          chatProvider.readChat(event.payload!);

          Navigator.of(context, rootNavigator: false)
              .pushNamed(
                SingleChatScreen.routeName,
                arguments: event.payload!,
              )
              .then((_) => chatProvider.currentChat = "");
        },
    );
  }

  Route<dynamic>? _buildRoute(settings) {
    switch (settings.name) {
      case SingleChatScreen.routeName:
        return MaterialPageRoute(
            builder: (context) => SingleChatScreen(settings.arguments as String));
      case AddGroupScreen.routeName:
        return MaterialPageRoute(
            builder: (context) => const AddGroupScreen());
      case GroupInfoScreen.routeName:
        return MaterialPageRoute(
            builder: (context) => GroupInfoScreen(settings.arguments as GroupChat));
      case ForwardMsgScreen.routeName:
        return MaterialPageRoute(
            builder: (context) => ForwardMsgScreen(settings.arguments as Message));
      default:
        return MaterialPageRoute(
          builder: (context) => _buildChatScreen(context),
        );
    }
  }

  Scaffold _buildChatScreen(BuildContext context) {
    _listenForNotifications(context);
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: const TopBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed(AddGroupScreen.routeName),
        child: const Icon(Icons.group_add_rounded, color: Colors.white),
      ),
      body: Stack(
        children: [
          GradienBackGround(MediaQuery.of(context).size.height * .3),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ActiveUsers(screenSize),
              Expanded(child: ChatSectionPage(screenSize)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Navigator(
      key: widget.navigatorKey,
      initialRoute: '/',
      onGenerateRoute: _buildRoute,
    );
  }

  @override
  bool get wantKeepAlive => true;
}
