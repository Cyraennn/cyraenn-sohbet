import 'package:flutter/material.dart';
import 'package:sohbet/cyraenn/cyraenn.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      elevation: 20,
      title: Row(
        children: [
          const CyraennLogo(boyut: 34),
          const SizedBox(width: 8),
          const Text(
            'Sohbet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
