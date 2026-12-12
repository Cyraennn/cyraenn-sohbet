import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sohbet/ekranlar/profil/bilesenler/tema/tema_degistirici.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/modeller/ayarlar.dart';
import 'package:sohbet/saglayicilar/ayar_saglayici.dart';

class UserSettingsScreen extends StatefulWidget {
  static const routeName = "/settingsScreen";
  const UserSettingsScreen({super.key});

  @override
  State<UserSettingsScreen> createState() => _UserSettingsScreenState();
}

class _UserSettingsScreenState extends State<UserSettingsScreen> {
  int pin = 0000;
  bool appLock = false;
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _controllerPIN = TextEditingController();

  late SettingsProvider _settingsProvider;
  late Settings _settings;

  @override
  Widget build(BuildContext context) {
    _settingsProvider = Provider.of<SettingsProvider>(context);
    _settings = _settingsProvider.settings;

    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            Theme.of(context).colorScheme.secondary.withOpacity(0.6),
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 16, top: 25, right: 16),
        child: ListView(
          children: [
            const Text(
              "Ayarlar",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            changeStep(context),
            const SizedBox(height: 25),
            Row(
              children: [
                Icon(Icons.person, color: _settings.schemeColor.secondary),
                const SizedBox(
                  width: 8,
                ),
                const Text("Tema",
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold))
              ],
            ),
            const Divider(height: 15, thickness: 2),
            const Padding(
              padding: EdgeInsets.only(top: 10, bottom: 25),
              child: ThemeChanger(),
            ),
            Row(
              children: [
                Icon(Icons.lock, color: _settings.schemeColor.secondary),
                const SizedBox(
                  width: 8,
                ),
                const Text("Uygulama Kilidi",
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold))
              ],
            ),
            const Divider(
              height: 15,
              thickness: 2,
            ),
            const SizedBox(
              height: 10,
            ),
            changePin(context)
          ],
        ),
      ),
    );
  }

  Widget changeStep(BuildContext context) {
    int stepsGoal = _settings.goalSteps;

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Bir sayı belirle'),
              content: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
              ),
              actions: [
                ElevatedButton(
                  child: const Text('Onayla'),
                  onPressed: () {
                    String numberText = _controller.text;
                    int number = int.tryParse(numberText) ?? 0;
                    setState(() => stepsGoal = number);
                    _settingsProvider.setNewGoalSteps(stepsGoal);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            );
          },
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Günlük adım hedefini değiştir",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          Row(
            children: [
              Text(
                stepsGoal.toString(),
                style: const TextStyle(color: Colors.grey),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget changePin(BuildContext context) {
    return GestureDetector(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Uygulama Kilidi",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          Transform.scale(
            scale: 0.7,
            child: CupertinoSwitch(
              value: appLock,
              onChanged: (bool val) {
                setState(
                  () {
                    appLock = val;
                    if (appLock) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text('PIN belirle'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  obscureText: true,
                                  controller: _controllerPIN,
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                            actions: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey[300],
                                    ),
                                    child: const Text('İptal',
                                        style: TextStyle(color: Colors.black)),
                                    onPressed: () {
                                      setState(() {
                                        appLock = false;
                                        _controllerPIN.text = "";
                                      });
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  ElevatedButton(
                                    child: const Text('Onayla'),
                                    onPressed: () {
                                      String numberText = _controllerPIN.text;
                                      int number =
                                          int.tryParse(numberText) ?? 0;
                                      if (numberText.length >= 6) {
                                        setState(() {
                                          pin = number;
                                          _controllerPIN.text = "";
                                        });
                                        Navigator.of(context).pop();
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
