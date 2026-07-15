# Mini Katalog Uygulaması

Bu proje, "Flutter Günlük Eğitim" programı kapsamında geliştirilen, sade ve profesyonel bir **Mini Katalog Uygulaması** taslağıdır. Uygulama, modern e-ticaret arayüzlerinden esinlenerek tamamen sıfırdan tasarlanmış olup zengin bir görsel deneyim sunar.

## Proje Özellikleri

- **Ürün Arama ve Filtreleme:** Arama çubuğuna yazılan metne ve kategori sekmelerine (Tümü, Cihazlar, Ses, Aksesuarlar) göre dinamik filtreleme.
- **Detaylı Ürün Sayfası:** Ürün görseli, fiyatı, detaylı açıklaması, dinamik renk seçimi alanı ve ürün özellikleri tablosu.
- **Sepet Durumu Yönetimi:** Detay sayfasından sepete ürün ekleme, sepet rozeti (badge) güncellemesi, sepetteki ürünlerin listelenmesi ve sepetten ürün çıkarma.
- **Satın Alma Simülasyonu:** Başarılı sipariş oluşturma bildirimi ve sipariş sonrası sepet temizleme akışı.
- **Asset Yönetimi:** Ürün bilgileri yerel bir JSON dosyasından dinamik olarak okunur. Görseller local asset olarak yönetilmektedir.
- **Saf Flutter Mimarisi (Sıfır Paket):** State yönetimi `ChangeNotifier` ve `InheritedNotifier` kullanılarak harici hiçbir paket (Provider, Riverpod, Bloc vb.) eklenmeden geliştirilmiştir.

## Kullanılan Teknolojiler ve Sürümler

- **Flutter Sürümü:** `3.44.4` (Channel Stable)
- **Dart Sürümü:** `3.12.2`
- **Tasarım Dili:** Material 3 ve Özel iOS/Apple esintili Minimal Tasarım

## Proje Yapısı

```text
lib/
├── main.dart                 # Uygulama giriş noktası ve CartProvider entegrasyonu
├── models/
│   └── product.dart          # Ürün veri modeli (fromJson/toJson metodları dahil)
├── screens/
│   ├── home_screen.dart      # Ana sayfa (Keşfet) / Arama ve Grid listeleme ekranı
│   ├── product_detail_screen.dart # Ürün detay ekranı ve renk seçimi
│   └── cart_screen.dart      # Sepet ekranı, tutar hesaplama ve ödeme butonu
└── state/
    └── cart_state.dart       # ValueNotifier tabanlı hafif state yönetim mimarisi
```

## Çalıştırma Adımları

Uygulamayı yerel makinenizde çalıştırmak için aşağıdaki adımları takip edebilirsiniz:

1. **Gerekli Bağımlılıkları Yükleyin:**
   ```bash
   flutter pub get
   ```

2. **Uygulamayı Başlatın:**
   Seçili cihazınızda (Emulator, Tarayıcı veya Fiziksel Cihaz) uygulamayı çalıştırmak için:
   ```bash
   flutter run
   ```

3. **Testleri Çalıştırın:**
   Yazılmış olan widget testlerini doğrulamak için:
   ```bash
   flutter test
   ```
