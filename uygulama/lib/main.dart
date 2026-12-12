import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/services.dart';
import 'package:sohbet/saglayicilar/ayar_saglayici.dart';
import 'package:sohbet/servisler/isar_servisi.dart';
import 'package:sohbet/servisler/bildirim_servisi.dart';
import 'package:provider/provider.dart';

import 'package:sohbet/ekranlar/uygulama_ekrani.dart';
import 'package:sohbet/saglayicilar/kimlik_saglayici.dart';
import 'package:sohbet/saglayicilar/soket_saglayici.dart';
import 'package:sohbet/ekranlar/kimlik/giris_ekrani.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MyApp());
}

Future<void> _loadAllSettings(SettingsProvider settingsProvider) async {
  await settingsProvider.loadSettings();
  IsarService.instance;
  NotificationService.instance.initNotification();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, SocketProvider>(
          create: (_) => SocketProvider(),
          update: (_, auth, socketProvider) => socketProvider!..update(auth),
        ),
      ],
      builder: (context, child) => FutureBuilder(
        future: _loadAllSettings(context.read<SettingsProvider>()),
        builder: (context, snapshot) {
          return snapshot.connectionState == ConnectionState.waiting
              ? const Center(child: CircularProgressIndicator())
              : const AppLoginWrapper();
        },
      ),
    );
  }
}

class AppLoginWrapper extends StatelessWidget {
  const AppLoginWrapper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sohbet',
      theme: context.watch<SettingsProvider>().settings.theme,
      // cyraenn: Türkçe yerelleştirme
      locale: const Locale('tr', 'TR'),
      supportedLocales: const [Locale('tr', 'TR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) => auth.isAuth
            ? const AppScreen()
            : FutureBuilder(
                future: auth.tryAutoLogin(),
                builder: (context, snapshot) =>
                    snapshot.connectionState == ConnectionState.waiting
                        ? const Center(child: CircularProgressIndicator())
                        : const AuthScreen(),
              ),
      ),
    );
  }
}
