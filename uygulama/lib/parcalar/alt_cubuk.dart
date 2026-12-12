import 'package:flutter/material.dart';
import 'package:sohbet/modeller/sekme_ogesi.dart';
import 'package:sohbet/saglayicilar/sohbet_saglayici.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/saglayicilar/gezinme_bildirici.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  final tabItemsList = const <TabItem>[
    TabItem("Ana Sayfa", Icons.home_rounded),
    TabItem("Sohbetler", Icons.chat_rounded),
    TabItem("Harita", Icons.location_on_rounded),
    TabItem("Arkadaşlar", Icons.people_alt_rounded),
    TabItem("Profil", Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    ChatProvider chatProvider = Provider.of<ChatProvider>(context);
    final navbarNotifier = Provider.of<NavbarNotifier>(context);

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: tabItemsList
          .map(
            (TabItem item) => BottomNavigationBarItem(
              label: item.label,
              icon: Stack(
                children: <Widget>[
                  Icon(item.icon),
                  if (item.label == "Sohbetler" && chatProvider.totalToRead > 0)
                    _showToReadBadge(context, chatProvider),
                ],
              ),
            ),
          )
          .toList(),
      onTap: (value) {
        if (value == navbarNotifier.tabIndex) {
          navbarNotifier.popAllRoutes(value);
        } else {
          navbarNotifier.tabIndex = value;
        }
      },
      currentIndex: navbarNotifier.tabIndex,
    );
  }

  Positioned _showToReadBadge(BuildContext context, ChatProvider chatProvider) {
    return Positioned(
      right: -1,
      child: Container(
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(5),
        ),
        constraints: const BoxConstraints(minWidth: 12, minHeight: 12),
        child: Text(
          "${chatProvider.totalToRead}",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 8,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
