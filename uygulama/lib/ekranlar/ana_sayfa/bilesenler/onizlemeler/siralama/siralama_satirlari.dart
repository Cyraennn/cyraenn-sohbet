import 'package:flutter/material.dart';
import 'package:sohbet/modeller/arkadas.dart';
import 'package:sohbet/ekranlar/ana_sayfa/bilesenler/onizlemeler/siralama/kullanici_sira_satiri.dart';

class TilesRanking extends StatelessWidget {
  const TilesRanking({super.key, required this.ranking});

  final List<Friend> ranking;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: ListView.separated(
        itemCount: ranking.length,
        separatorBuilder: (context, index) => const Divider(thickness: 1),
        itemBuilder: (context, index) {
          final user = ranking[index];
          return UserRankTile(
            username: user.username,
            imageUrl: user.imageUrl,
            totalSteps: user.steps,
            position: index + 1,
          );
        },
      ),
    );
  }
}
