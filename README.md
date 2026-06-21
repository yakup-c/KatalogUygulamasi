# Mini Katalog Uygulaması

Bu proje, Flutter haftalık eğitimi kapsamında geliştirilmiş, e-ticaret tarzı çalışan dinamik ve kart tabanlı bir **Mini Katalog Uygulaması**'dır. Başlangıç seviyesindeki geliştiriciler için mobil uygulama geliştirmenin temel yapı taşlarını ve mimari prensiplerini öğretmeyi amaçlar.

## 🚀 Proje Hakkında ve Özellikler

Uygulama, yerel bir veri tabanından (JSON dosyasından) okunan ürünlerin GridView ızgara sistemi içinde kartlar halinde listelenmesini, kategorilere göre filtrelenmesini ve tıklandığında detaylarının gösterilmesini sağlar.

### Ödev Çıktıları ve Kazanımlar:
- **Çalışan Uygulama:** Modern tasarımlı ve akıcı çalışan bir ürün kataloğu.
- **Ekran Yapısı:** Ana Sayfa (Ürün Listesi) ve Ürün Detay ekranı.
- **Navigasyon (Navigator):** Sayfalar arası geçiş adlandırılmış rotalar (Named Routes) ile kurulmuştur (`/` ve `/detail`).
- **Route Arguments:** Listeden detay sayfasına geçiş yaparken seçilen ürünün verisi argüman (zarf) olarak taşınmıştır.
- **Kategori Filtreleme (Premium Görünüm):** Üst kısımdaki yatay butonlar (Chips) vasıtasıyla ürünler kategorisine göre anında filtrelenebilir.
- **State Güncellemesi:** Kartlardaki veya detay ekranındaki favori (kalp) ikonuna tıklandığında durum (`setState`) anında güncellenir ve ana sayfadaki favori sayacında toplam sayı yansıtılır.
- **Asset Yönetimi:** Ürün bilgileri `assets/products.json` dosyasından yüklenir; ürün görselleri yerel `assets/images/` dizininden dinamik olarak yüklenir.
- **Klasör Yapısı:** Clean Architecture (Temiz Mimari) kurallarına uygun klasörleme yapılmıştır.

---

## 🛠️ Kullanılan Teknolojiler

- **Flutter Sürümü:** `3.44.2`
- **Dart Sürümü:** `3.12.2`
- **Tasarım:** Material 3 ve Özel Renk Şeması (Teal Paleti)

---

## 📂 Proje Klasör Yapısı

```
lib/
├── models/
│   └── product.dart           # Ürün veri modeli, JSON dönüştürmeleri ve copyWith fonksiyonu
├── screens/
│   ├── product_list_screen.dart # GridView ve kategori filtreleme sunan ana liste ekranı
│   └── product_detail_screen.dart # Seçilen ürünün detayını gösteren detay ekranı
├── widgets/
│   └── product_card.dart      # Grid listesindeki her bir ürünü temsil eden tıklanabilir kart
└── main.dart                  # Rotaların tanımlandığı ve uygulamanın başlatıldığı giriş noktası
assets/
├── products.json              # Ürün bilgilerini tutan yerel veri kaynağı
└── images/                    # Ürünlere ait yerel görsel dosyaları
test/
└── widget_test.dart           # Yerel dosyaları taklit eden (mock) arayüz ve yükleme duman testi
```

---

## 💻 Çalıştırma Adımları

Uygulamayı yerel makinenizde çalıştırabilmek için aşağıdaki adımları sırasıyla uygulayınız:

1. **Bağımlılıkları ve Varlıkları İndirin:**
   Proje kök dizininde terminali açıp bağımlılıkları ve yerel varlıkları projeye yükleyin:
   ```bash
   flutter pub get
   ```

2. **Statik Kod Analizini Çalıştırın (Hata Kontrolü):**
   Kodda herhangi bir hata veya uyarı (warning) olmadığını doğrulamak için:
   ```bash
   flutter analyze
   ```

3. **Birim/Arayüz Testlerini Koşun:**
   Uygulamanın düzgün yüklendiğini ve listeleme yaptığını test etmek için:
   ```bash
   flutter test
   ```

4. **Uygulamayı Başlatın:**
   Bağlı cihazınızda veya emülatörünüzde projeyi ayağa kaldırın:
   ```bash
   flutter run
   ```
