import 'package:flutter/material.dart';
import 'package:sohbet/modeller/sohbet/mesajlar/icerik/resim_icerigi.dart';

class ImageMessage extends StatelessWidget {
  final ImageContent image;

  const ImageMessage({required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Hero(
        tag: image.get().path,
        child: Image.file(
          image.get(),
          height: 148,
        ),
      ),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => Hero(
            tag: image.get().path,
            child: Image.file(image.get()),
          ),
        ),
      ),
    );
  }
}
