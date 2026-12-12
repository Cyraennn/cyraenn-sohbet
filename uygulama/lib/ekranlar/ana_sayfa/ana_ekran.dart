import 'package:flutter/material.dart';
import 'package:sohbet/parcalar/ust_cubuk.dart';

import 'package:sohbet/ekranlar/ana_sayfa/siralama_ekrani.dart';
import 'package:sohbet/ekranlar/ana_sayfa/bilesenler/ana_kart.dart';
import 'package:sohbet/ekranlar/ana_sayfa/bilesenler/ana_baslik.dart';
import 'package:sohbet/ekranlar/ana_sayfa/bilesenler/onizlemeler/onizleme_sayfalari.dart';

class HomeScreen extends StatefulWidget {
  final GlobalKey navigatorKey;

  const HomeScreen({required this.navigatorKey, super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
      
  Route<dynamic>? _buildRoute(settings) {
    switch (settings.name) {
      case RankingScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => const RankingScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => _buildOnScreen(context),
        );
    }
  }

 Scaffold _buildOnScreen(BuildContext context) {
    super.build(context);

    return const Scaffold(
      appBar: TopBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeadingHome(),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: CardHome(
                      imgPath: "home/chat_icon.png",
                      nameCard: "Sohbet",
                      description:
                          "Arkadaşlarınla özel sohbetler başlat",
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: CardHome(
                      imgPath: "home/map_icon.png",
                      nameCard: "Harita",
                      description:
                          "Arkadaşlarının canlı konumlarını keşfet",
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: CardHome(
                      imgPath: "home/friends_icon.png",
                      nameCard: "Arkadaşlar",
                      description:
                          "Yeni insanlarla tanış, arkadaşlık isteklerini gönder ve görüntüle",
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: CardHome(
                      imgPath: "home/profile_icon.png",
                      nameCard: "Profil",
                      description:
                          "Kişisel bilgilerini gör, temanı ve diğer ayarları özelleştir",
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: PreviewsPageView(),
            ),
          ],
        ),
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
