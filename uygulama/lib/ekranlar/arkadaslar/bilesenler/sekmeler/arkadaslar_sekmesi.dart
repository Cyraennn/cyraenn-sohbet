import 'package:flutter/material.dart';
import 'package:sohbet/modeller/arkadas.dart';
import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';
import 'package:sohbet/ekranlar/arkadaslar/bilesenler/kullanici_satirlari.dart';
import 'package:provider/provider.dart';

class FriendsTab extends StatelessWidget {
  const FriendsTab({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    List<Friend> friends = Provider.of<UsersProvider>(context).friends;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            alignment: Alignment.topLeft,
            child: Text(
              "ARKADAŞLARIM (${friends.length})",
              style: TextStyle(
                fontSize: theme.textTheme.bodyLarge!.fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        friends.isEmpty
            ? const SliverFillRemaining(
                child: Center(
                  child: Text("Henüz arkadaşın yok"),
                ),
              )
            : UserTiles(users: friends),
        const SliverToBoxAdapter(child: SizedBox(height: 250)),
      ],
    );
  }
}
