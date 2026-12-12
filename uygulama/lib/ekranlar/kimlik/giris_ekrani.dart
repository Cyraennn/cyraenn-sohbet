import 'package:flutter/material.dart';
import 'package:sohbet/cyraenn/cyraenn.dart';

import 'package:sohbet/parcalar/gecisli_arka_plan.dart';
import 'package:sohbet/ekranlar/kimlik/bilesenler/giris_formu.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          const GradienBackGround(double.infinity),
          CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: screenSize.height * 0.02),
                      child: CyraennLogo(boyut: screenSize.height * 0.11),
                    ),
                    Text(
                      'Sohbet',
                      style: TextStyle(
                        color:
                            Theme.of(context).primaryTextTheme.bodyLarge?.color,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                            maxWidth: screenSize.width > screenSize.height
                                ? screenSize.width * 0.4
                                : double.infinity),
                        child: const AuthForm(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const CyraennImza(renk: Colors.white70),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
