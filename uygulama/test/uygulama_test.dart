// cyraenn — tema ayarı testleri.
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet/modeller/ayarlar.dart';

void main() {
  test('varsayılan tema koyu + turuncu', () {
    final ayar = Settings();
    expect(ayar.darkMode, isTrue);
    expect(ayar.themeScheme, FlexScheme.orangeM3);
  });

  test('bilinmeyen tema adı çökmez, turuncuya döner', () {
    final ayar = Settings()..themeString = 'FlexScheme.yokBoyleBirTema';
    expect(ayar.themeScheme, FlexScheme.orangeM3);
  });
}
