import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/saglayicilar/gezinme_bildirici.dart';

class CardHome extends StatefulWidget {
  const CardHome({
    super.key,
    required this.imgPath,
    required this.nameCard,
    required this.description,
  });

  final String imgPath;
  final String nameCard;
  final String description;

  @override
  State<CardHome> createState() => _CardHomeState();
}

class _CardHomeState extends State<CardHome> {
  @override
  Widget build(BuildContext context) {
    NavbarNotifier navbarNotifier =
        Provider.of<NavbarNotifier>(context, listen: false);
    Pages page;

    switch (widget.nameCard) {
      case 'Sohbet':
        page = Pages.chatsScreen;
        break;
      case 'Harita':
        page = Pages.mapViewScreen;
        break;
      case 'Arkadaşlar':
        page = Pages.friendsScreen;
        break;
      case 'Profil':
        page = Pages.profileScreen;
        break;
      default:
        page = Pages.homeScreen;
    }

    return InkWell(
      onTap: () {
        navbarNotifier.changePage(page);
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/${widget.imgPath}",
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 8),
              Text(widget.nameCard,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(
                widget.description,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
