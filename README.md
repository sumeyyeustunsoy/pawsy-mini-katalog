# Pawsy - Pet Essentials

Flutter ile hazırlanmış, evcil hayvan ürünlerini keşfetmeye yönelik mini katalog uygulaması. Ürünler kategorilere göre görüntülenebilir, aranabilir, detayları incelenebilir ve eğitim amaçlı sepete eklenebilir.

## Özellikler

- Ürünleri `GridView` ile listeleme
- Ürün adına ve kategorisine göre arama ve filtreleme
- Ürün detay ekranına `Navigator` ve route arguments ile geçiş
- Sepete ürün ekleme, çıkarma ve adet değiştirme
- Sepet toplamını hesaplama ve boş sepet görünümü
- Sepetten teslimat adresi onayına, ardından demo ödeme adımına geçiş
- Demo sipariş oluşturma ve profil ekranında sipariş geçmişini görüntüleme
- Siparişler için yerel iade talebi oluşturma
- Teslimat adresini ve kayıtlı demo kart özetini profilden güncelleme
- Sepet, beğenilenler, adres, kart özeti, sipariş ve iade bilgilerini cihazda saklama
- `assets/data/products.json` kataloğunu yükleme ve WantAPI'den gelen uygun ürünleri ekleme; API erişilemezse yerel JSON ile çalışmaya devam etme
- API verisinde ürün görseli varsa gösterme, yüklenemezse uygulama içi illüstrasyonu kullanma

Bu uygulama eğitim amaçlıdır; gerçek sipariş veya ödeme işlemi yapmaz.
Kart numarasının tamamı, son kullanma tarihi ve CVV kaydedilmez; kart özetinde yalnızca son dört hane tutulur.

## Kullanılan teknolojiler

- Flutter 3.38.7
- Dart 3.10.7
- Yerel sepet ve beğenilenler kaydı için `shared_preferences` 2.5.2

## Çalıştırma

1. Flutter SDK 3.38.7 veya uyumlu bir stable sürümünü kur.
2. Proje klasöründe terminal açıp `flutter pub get` komutunu çalıştır.
3. Android cihazı veya emülatörü bağla.
4. `flutter run` komutuyla uygulamayı başlat.

## Proje yapısı

`lib/features/catalog` katalog özelliğini data, domain ve presentation katmanlarına ayırır. `presentation/viewmodels` klasöründeki ChangeNotifier sınıfları MVVM durum yönetimini sağlar. `lib/features/cart` sepet durumunu yönetir; `assets/data/products.json` çevrimdışı katalog verisidir.

## Ekran görüntüleri

Uygulamanın temel ekranları aşağıda yer almaktadır.

### Ana sayfa

![Pawsy ana sayfa](screenshots/Anasayfa.webp)

### Beğenilenler

![Pawsy beğenilenler sayfası](screenshots/Favoriler.webp)

### Ürün detayı

![Pawsy ürün detay sayfası](screenshots/UrunDetaySayfasi.webp)

### Sepet

![Pawsy sepet sayfası](screenshots/UrunListesiSepet.webp)

### Boş sepet

![Pawsy boş sepet sayfası](screenshots/BosSepet.webp)
