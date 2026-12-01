# Pawsy tasarım rehberi

## Ürün fikri

Pawsy; kedi ve köpekler için oyuncak, yürüyüş, beslenme ve dinlenme ürünlerini gösteren eğitim amaçlı bir mini katalogdur. Sepetteki tamamlama işlemi yalnızca arayüz simülasyonudur.

## Görsel kimlik

- Ana renk: orman yeşili `#24594B`
- Metin rengi: koyu yeşil-gri `#243A35`
- Vurgu: yumuşak mercan `#E98469`
- Zemin: sıcak kırık beyaz `#F8F6F0`
- Kartlar: beyaza yakın `#FFFEFB`
- Ürün görselleri: API görseli varsa gösterilir; yoksa JSON’daki emoji yerel illüstrasyon olarak kullanılır.
- Yuvarlatılmış köşeler, geniş boşluklar ve yumuşak pastel ürün alanları kullanılır.

## Ekranlar ve akış

1. **Keşfet:** Pawsy başlığı, marka banner’ı, arama alanı, kategori filtreleri ve iki sütunlu ürün kataloğu.
2. **Ürün detayı:** Büyük ürün görseli, kategori, fiyat, açıklama ve sabit “Sepete ekle” butonu.
3. **Sepetim:** Ürün satırları, miktar artırma/azaltma, kaldırma, toplam fiyat ve boş sepet görünümü.

Katalogdan bir ürüne dokununca ürün nesnesi `Navigator` route arguments ile detay ekranına aktarılır. Alt gezinme menüsü Keşfet ve Sepetim arasında geçiş sağlar.

## Örnek ekrandan ayrılan yaklaşım

Pawsy teknoloji ürünleri veya hediye mağazası görünümü kullanmaz. Evcil hayvan temasına uygun yeşil ve mercan paleti, pati ikonografisi, pastel ürün illüstrasyonları ve keşif odaklı banner ile kendi görsel dili vardır.
