# Sohbet

**Geliştiren: cyraenn**

Gerçek zamanlı mesajlaşma, canlı konum paylaşımı ve adım sayarlı arkadaş sıralaması sunan mobil uygulama. Flutter istemcisi + FastAPI/Socket.IO sunucusu.

## Özellikler
- Birebir ve grup sohbetleri; metin, fotoğraf, dosya ve sesli mesaj; mesaj iletme
- Sohbetleri bölümlere ayırma (Tümü, Arkadaşlar, Aile, kendi bölümlerin)
- Arkadaşlık istekleri, rehberden kişi önerisi, kullanıcı arama
- Arkadaşların canlı konumunu gösteren harita (OpenStreetMap)
- Adım sayar: günlük/haftalık sıralama, kalori ve mesafe, haftalık grafik
- Uygulama kilidi (PIN), tema rengi ve karanlık mod; Türkçe arayüz, varsayılan koyu + turuncu cyraenn teması

## Klasörler
| Klasör | İçerik |
|---|---|
| `uygulama/` | Flutter istemcisi (Android) |
| `sunucu/` | FastAPI + Socket.IO + MongoDB sunucusu, Docker ile |

## Sunucuyu çalıştırma
```
cd sunucu
cp .env.example .env      # SECRET_KEY ve Firebase değerlerini doldurun
docker compose up --build # http://localhost:8000
```
Profil fotoğrafları Firebase Storage'a yüklenir: kendi Firebase projenizin servis hesabı anahtarını `sunucu/app/helpers/credentials.json` olarak koyun (git'e girmez).

## Uygulamayı çalıştırma
```
cd uygulama
flutter run --dart-define=SUNUCU_ADRESI=http://192.168.1.20:8000
```
Varsayılan adres emülatör için `http://10.0.2.2:8000`. Davet mesajındaki indirme linki için `--dart-define=INDIRME_LINKI=https://...` verin.

## Testler
```
cd uygulama && flutter test
```

## Atıf
Bu proje, Manuel Arto ve Andrea Napoli'nin Bologna Üniversitesi'nde (2023) geliştirdiği *Livechat* projesinden türetilmiştir.
