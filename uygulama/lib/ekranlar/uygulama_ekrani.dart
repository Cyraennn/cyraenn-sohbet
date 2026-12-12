import 'package:flutter/material.dart';
import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:sohbet/saglayicilar/konum_saglayici.dart';
import 'package:sohbet/saglayicilar/gezinme_bildirici.dart';
import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';
import 'package:sohbet/saglayicilar/adim_saglayici.dart';
import 'package:sohbet/ekranlar/profil/profil_ekrani.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/saglayicilar/kimlik_saglayici.dart';
import 'package:sohbet/saglayicilar/soket_saglayici.dart';
import 'package:sohbet/parcalar/alt_cubuk.dart';
import 'package:sohbet/ekranlar/sohbet/sohbetler_ekrani.dart';
import 'package:sohbet/ekranlar/arkadaslar/arkadaslar_ekrani.dart';
import 'package:sohbet/ekranlar/ana_sayfa/ana_ekran.dart';
import 'package:sohbet/ekranlar/harita/harita_ekrani.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  final List<GlobalKey<NavigatorState>> keys = List.generate(5, (index) => GlobalKey());
  late final List<Widget> _tabScreens;

  @override
  void initState() {
    super.initState();
    _tabScreens = <Widget>[
      HomeScreen(navigatorKey: keys[0]),
      ChatsScreen(navigatorKey: keys[1]),
      MapViewScreen(navigatorKey: keys[2]),
      FriendsScreen(navigatorKey: keys[3]),
      ProfileScreen(navigatorKey: keys[4]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final SocketProvider socketProvider = Provider.of<SocketProvider>(context, listen: false);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<NavbarNotifier>(
          create: (_) => NavbarNotifier(keys),
        ),
        ChangeNotifierProxyProvider<AuthProvider, UsersProvider>(
          create: (_) {
              UsersProvider usersProvider = UsersProvider();
              socketProvider.usersProvider = usersProvider;
              return usersProvider;
            },
          update:(context, auth, friends) => friends!..update(auth.authUser),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ChatProvider>(
          create: (_) {
              ChatProvider chatProvider = ChatProvider();
              socketProvider.chatProvider = chatProvider;
              return chatProvider;
            },
          update:(context, auth, chat) => chat!..update(auth.authUser),
        ),
        ChangeNotifierProxyProvider<AuthProvider, LocationProvider>(
          create: (_) => LocationProvider(),
          update:(context, auth, location) => location!..update(auth.authUser),
        ),
        ChangeNotifierProxyProvider<AuthProvider, StepsProvider>(
          create: (_) => StepsProvider(),
          update:(context, auth, steps) => steps!..update(auth.authUser),
        ),
      ],
      builder: (context, child) {
        NavbarNotifier navbarNotifier = context.watch<NavbarNotifier>();

        return WillPopScope(
        onWillPop: () async => await navbarNotifier.onBackButtonPressed(),
        child: Scaffold(
          bottomNavigationBar: const BottomBar(),
          body: IndexedStack(
            index: navbarNotifier.tabIndex,
            children: _tabScreens,
          ),
        ),
      );
      }
    );
  }
}
