import 'package:flutter/material.dart';
import 'package:sohbet/modeller/kimlik/kimlik_kullanici.dart';
import 'package:sohbet/saglayicilar/kullanici_saglayici.dart';
import 'package:sohbet/ekranlar/ana_sayfa/bilesenler/onizlemeler/siralama/kullanici_sira_satiri.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/arkadas.dart';
import 'package:sohbet/modeller/kullanici.dart';
import 'package:sohbet/saglayicilar/kimlik_saglayici.dart';
import 'package:sohbet/saglayicilar/adim_saglayici.dart';
import 'package:sohbet/ekranlar/ana_sayfa/siralama_ekrani.dart';

class PreviewRanking extends StatefulWidget {
  const PreviewRanking({super.key});

  @override
  State<PreviewRanking> createState() => _PreviewRankingState();
}

class _PreviewRankingState extends State<PreviewRanking> {
  int myRank = 0;

  @override
  Widget build(BuildContext context) {
    AuthUser authUser = Provider.of<AuthProvider>(context).authUser!;
    StepsProvider stepsProvider = Provider.of<StepsProvider>(context);
    UsersProvider usersProvider = Provider.of<UsersProvider>(context);

    List<User> ranks = getDailyRanking(authUser, stepsProvider.steps, usersProvider);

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
              "Günlük Sıralama",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const Divider(thickness: 1),
          Expanded(
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ranks.length,
              itemBuilder: (context, index) {
                User user = ranks[index];
                bool isMe = user.username == authUser.username;
                int steps = isMe
                    ? stepsProvider.steps
                    : (user as Friend).steps;

                return UserRankTile(
                  username: user.username,
                  imageUrl: user.imageUrl,
                  totalSteps: steps,
                  position: isMe ? myRank+1 : index+1,
                );
              },
              separatorBuilder: (context, index) => const Divider(thickness: 1),
            ),
          ),
          const Divider(thickness: 1),
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: false)
                .pushNamed(RankingScreen.routeName),
            child: const Text("Tüm sıralamayı göster"),
          ),
        ],
      ),
    );
  }

  List<User> getDailyRanking(AuthUser authUser, int steps, UsersProvider usersProvider) {
    List<User> ranks = List.from(usersProvider.friends)
      ..sort((a, b) => (b as Friend).steps.compareTo((a as Friend).steps));

    myRank = 0;
    while (myRank < ranks.length &&
        steps < (ranks[myRank] as Friend).steps) {
      myRank++;
    }
    ranks.insert(myRank > 2 ? 2 : myRank, authUser);

    return ranks.take(3).toList();
  }
}
