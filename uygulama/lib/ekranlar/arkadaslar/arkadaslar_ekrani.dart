import 'package:floating_tabbar/Models/tab_item.dart';
import 'package:floating_tabbar/floating_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:sohbet/ekranlar/arkadaslar/bilesenler/sekmeler/kullanici_bul_sekmesi.dart';
import 'package:sohbet/parcalar/arama_cubugu.dart';
import 'package:sohbet/parcalar/ust_cubuk.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/kimlik/kimlik_kullanici.dart';
import 'package:sohbet/saglayicilar/kimlik_saglayici.dart';
import 'package:sohbet/ekranlar/arkadaslar/bilesenler/paylas_karti.dart';
import 'package:sohbet/ekranlar/arkadaslar/bilesenler/sekmeler/istekler_sekmesi.dart';
import 'package:sohbet/ekranlar/arkadaslar/bilesenler/sekmeler/arkadaslar_sekmesi.dart';
import 'package:sohbet/ekranlar/arkadaslar/bilesenler/sekmeler/onerilenler_sekmesi.dart';

class FriendsScreen extends StatefulWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const FriendsScreen({required this.navigatorKey, super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen>
    with AutomaticKeepAliveClientMixin {
  String _searchString = "";

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(
      () {
        setState(() => _searchString = _searchController.text);
        if (_searchString.isEmpty) FocusScope.of(context).unfocus();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    AuthUser user = Provider.of<AuthProvider>(context, listen: false).authUser!;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: const TopBar(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            CustomSearchBar(
              text: "Yeni arkadaş bul",
              searchController: _searchController,
            ),
            if (_searchString.isEmpty) ...[
              ShareCard(user: user),
              Expanded(
                child: FloatingTabBar(
                  children: _buildTabs(),
                  useNautics: true,
                  showTabLabelsForFloating: true,
                  inactiveColor: Colors.transparent,
                ),
              )
            ] else
              Expanded(child: FindUsersTab(_searchString))
          ],
        ),
      ),
    );
  }

  List<TabItem> _buildTabs() {
    return [
      const TabItem(
        onTap: null,
        title: Text("Arkadaşlar"),
        selectedLeadingIcon: Icon(Icons.person_pin_rounded),
        tab: FriendsTab(),
      ),
      const TabItem(
        onTap: null,
        title: Text("Önerilenler"),
        selectedLeadingIcon: Icon(Icons.emoji_people),
        tab: SuggestedFriendsTab(),
      ),
      const TabItem(
        onTap: null,
        title: Text("İstekler"),
        selectedLeadingIcon: Icon(Icons.notifications),
        tab: FriendsRequestsTab(),
        // showBadge: true,
        // badgeCount: 10, // TODO: show requests count
      ),
    ];
  }

  @override
  bool get wantKeepAlive => true;
}
