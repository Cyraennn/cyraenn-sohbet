// Geliştiren: cyraenn
import 'package:flutter/material.dart';
import 'package:sohbet/cyraenn/cyraenn.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const kalin = TextStyle(fontWeight: FontWeight.bold);

    Widget satir(String etiket, String deger, {TextStyle? stil}) => Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Wrap(
            spacing: 8,
            children: [Text(etiket, style: kalin), Text(deger, style: stil)],
          ),
        );

    return AlertDialog(
      icon: const CyraennLogo(boyut: 52),
      title: Text(
        'Uygulama Hakkında',
        style: TextStyle(fontSize: theme.textTheme.bodyLarge!.fontSize! + 5),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Mesajlaşma ve sosyal ağ uygulamamıza hoş geldin!'),
            const SizedBox(height: 16),
            Text('Başlıca özellikler:',
                style: kalin.copyWith(fontSize: theme.textTheme.bodyLarge?.fontSize)),
            const SizedBox(height: 6),
            const Text('- Mesajlaşma ve arkadaşlık istekleri'),
            const SizedBox(height: 6),
            const Text('- Birebir sohbetler ve grup oluşturma'),
            const SizedBox(height: 6),
            const Text('- Arkadaşlarının canlı konumunu gösteren harita'),
            const SizedBox(height: 6),
            const Text('- Fiziksel aktiviteni takip eden adım sayarlı sıralama'),
            const SizedBox(height: 16),
            const Text('Uygulamamızı seçtiğin için teşekkürler! İyi eğlenceler!'),
            satir('Sürüm:', '1.1.0'),
            satir('Geliştiren:', 'cyraenn',
                stil: const TextStyle(
                    color: CyraennRenk.turuncu, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            const Text(
              'Manuel Arto ve Andrea Napoli\'nin Livechat projesinden türetilmiştir.',
              style: TextStyle(fontSize: 12, color: CyraennRenk.soluk),
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Kapat'),
        ),
      ],
    );
  }
}
