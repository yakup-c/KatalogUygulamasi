import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // rootBundle ile yerel asset dosyalarını yüklemek için
import '../models/product.dart';
import '../widgets/product_card.dart';

/// Tüm ürünlerin listelendiği, kategori filtreleme yapılabildiği katalog ana ekranı.
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> _allProducts = []; // JSON'dan gelen ham liste
  List<Product> _filteredProducts = []; // Ekranda gösterilen filtrelenmiş liste
  String _selectedCategory = 'Tümü'; // Seçili kategori filtresi
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadProductsFromAssets();
  }

  /// Felsefe: Asenkron (Async) Programlama.
  /// Yerel bir JSON dosyasını okumak zaman alan bir işlem olduğundan 'async' ve 'await' kullanıyoruz.
  /// İşlem bitene kadar arayüzde bir yüklenme çarkı (CircularProgressIndicator) gösterilir.
  Future<void> _loadProductsFromAssets() async {
    try {
      // 1. JSON dosyasını metin (String) olarak oku
      final String jsonString = await rootBundle.loadString(
        'assets/products.json',
      );

      // 2. Metni Dart harita/liste (Map/List) yapısına dönüştür
      final List<dynamic> decodedJson = json.decode(jsonString);

      // 3. Her bir öğeyi Product model nesnesine dönüştür
      final List<Product> products = decodedJson
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();

      setState(() {
        _allProducts = products;
        _applyFilter();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = "Katalog verileri yüklenirken bir hata oluştu: $e";
        _isLoading = false;
      });
    }
  }

  /// Kategori filtresini uygulayan fonksiyon.
  void _applyFilter() {
    setState(() {
      if (_selectedCategory == 'Tümü') {
        _filteredProducts = List.from(_allProducts);
      } else {
        _filteredProducts = _allProducts
            .where((p) => p.category == _selectedCategory)
            .toList();
      }
    });
  }

  /// Basit State Güncelleme Örneği:
  /// Kullanıcı favori ikonuna bastığında ürünün durumunu günceller ve UI'ı yeniden çizer.
  void _toggleFavorite(int index) {
    // Tıklanan ürünün kimliğini (ID) bul
    final product = _filteredProducts[index];

    // Ham listedeki asıl indeksini bul (çünkü filtreleme sonrası indeksler kaymış olabilir)
    final mainListIndex = _allProducts.indexWhere((p) => p.id == product.id);

    if (mainListIndex != -1) {
      setState(() {
        // copyWith kullanarak ilgili ürünün favori durumunu tersine çeviriyoruz (True ise False, False ise True)
        _allProducts[mainListIndex] = _allProducts[mainListIndex].copyWith(
          isFavorite: !_allProducts[mainListIndex].isFavorite,
        );
        // Filtreyi tekrar uygula ki ekran güncellensin
        _applyFilter();
      });

      // Kullanıcıya işlemin başarılı olduğuna dair bir geribildirim (SnackBar) veriyoruz
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _allProducts[mainListIndex].isFavorite
                ? '${product.name} favorilere eklendi!'
                : '${product.name} favorilerden çıkarıldı.',
          ),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  /// Detay sayfasından dönerken güncellenen favori durumunu yakalamak için navigasyonu sarmalayan fonksiyon.
  Future<void> _navigateToDetail(Product product) async {
    // Navigator.pushNamed Future döner. Detay sayfasından geri çıkılırken pop() içine veri koyulursa buraya düşer.
    final result = await Navigator.pushNamed(
      context,
      '/detail',
      arguments: product,
    );

    // Eğer detay sayfasında favori durumu değiştirilip geri dönüldüyse listeyi güncelle
    if (result != null && result is Product) {
      final mainIndex = _allProducts.indexWhere((p) => p.id == result.id);
      if (mainIndex != -1) {
        setState(() {
          _allProducts[mainIndex] = result;
          _applyFilter();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Kategorileri dinamik olarak toplayıp "Tümü" seçeneği ile birleştiriyoruz.
    final categories = ['Tümü', ..._allProducts.map((p) => p.category).toSet()];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mini Katalog',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Sağ köşede favorilenmiş ürünlerin sayısını gösteren küçük bir sayaç (Basit State göstergesi)
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Badge(
                label: Text(
                  _allProducts.where((p) => p.isFavorite).length.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                backgroundColor: Colors.red,
                child: const Icon(Icons.favorite, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            )
          : Column(
              children: [
                // Kategori Filtreleme Çipleri (Chips) - Premium görünüm için
                SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = _selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (bool selected) {
                            if (selected) {
                              setState(() {
                                _selectedCategory = category;
                                _applyFilter();
                              });
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
                // Ürünlerin 2'li ızgara (Grid) şeklinde listelenmesi
                Expanded(
                  child: _filteredProducts.isEmpty
                      ? const Center(
                          child: Text('Bu kategoride ürün bulunamadı.'),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          // Felsefe: GridView.builder veriyi ekranda kaydırdıkça tembelce (lazy-loading) çizer.
                          // Bu sayede binlerce eleman olsa bile performans kaybı yaşanmaz.
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2, // Satırda 2 kart
                                childAspectRatio:
                                    0.72, // Genişlik/Yükseklik oranı (taşmaları engeller)
                                crossAxisSpacing: 12, // Yatay boşluk
                                mainAxisSpacing: 12, // Dikey boşluk
                              ),
                          itemCount: _filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = _filteredProducts[index];
                            return ProductCard(
                              product: product,
                              onFavoriteToggle: () => _toggleFavorite(index),
                              onTap: () => _navigateToDetail(product),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
