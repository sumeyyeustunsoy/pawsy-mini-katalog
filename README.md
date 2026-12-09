# Pawsy - Pet Essentials

Flutter ile hazırlanmış, evcil hayvan ürünlerini keşfetmeye yönelik mini katalog uygulaması. Ürünler kategorilere göre görüntülenebilir, aranabilir, detayları incelenebilir ve eğitim amaçlı sepete eklenebilir.

## Özellikler

- Ürünleri `GridView` ile listeleme
- Ürün adına ve kategorisine göre arama ve filtreleme
- Ürün detay ekranına `Navigator` ve route arguments ile geçiş
- Sepete ürün ekleme, çıkarma ve adet değiştirme
- Sepet toplamını hesaplama ve boş sepet görünümü
- Önce WantAPI üzerinden veri alma; uygun ürün bulunamazsa `assets/data/products.json` dosyasından yükleme
- API verisinde ürün görseli varsa gösterme, yüklenemezse uygulama içi illüstrasyonu kullanma

Bu uygulama eğitim amaçlıdır; gerçek sipariş veya ödeme işlemi yapmaz.

## Kullanılan teknolojiler

- Flutter 3.38.7
- Dart 3.10.7
- Yalnızca Flutter SDK bileşenleri; ek paket kullanılmamıştır.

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

![Pawsy ana sayfa](docs/screenshots/Anasayfa.webp)

### Beğenilenler

![Pawsy beğenilenler sayfası](docs/screenshots/Favoriler.webp)

### Ürün detayı

![Pawsy ürün detay sayfası](docs/screenshots/UrunDetaySayfasi.webp)

### Sepet

![Pawsy sepet sayfası](docs/screenshots/UrunListesiSepet.webp)

### Boş sepet

![Pawsy boş sepet sayfası](docs/screenshots/BosSepet.webp)
