import 'package:flutter/material.dart';
import '../models/product.dart';

/// Ürünün detaylı açıklamalarını, fiyatını ve görselini gösteren ekran.
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Product? _product; // Yerel durumu tutacak değişken
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // didChangeDependencies: BuildContext tamamen hazır olduğunda çalışır.
    // Felsefe: Route Arguments okumak için BuildContext gerektiğinden, bu işlemi initState yerine burada yapıyoruz.
    if (!_isInitialized) {
      // Navigator.pushNamed ile gönderdiğimiz 'arguments' (zarf) değerini alıp Product nesnesine döküyoruz.
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args is Product) {
        _product = args;
      }
      _isInitialized = true;
    }
  }

  /// Detay sayfasında favori durumunu değiştiren ve arayüzü güncelleyen fonksiyon.
  void _toggleFavorite() {
    if (_product == null) return;
    
    setState(() {
      _product = _product!.copyWith(isFavorite: !_product!.isFavorite);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _product!.isFavorite
              ? '${_product!.name} favorilere eklendi!'
              : '${_product!.name} favorilerden çıkarıldı.',
        ),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_product == null) {
      return const Scaffold(
        body: Center(child: Text('Ürün bulunamadı.')),
      );
    }

    final product = _product!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // Felsefe: Custom geri butonu koyarak, geri çıkarken güncellenmiş ürün nesnesini
        // bir önceki sayfaya (ProductListScreen) geri gönderiyoruz.
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, product);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              product.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: product.isFavorite ? Colors.red : null,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ürün Görseli
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey[100],
              ),
              child: Image.asset(
                product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                  );
                },
              ),
            ),
            
            // Detaylar Paneli
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kategori ve Fiyat
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          product.category,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      Text(
                        '₺${product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Ürün Başlığı
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Bölücü Çizgi
                  const Divider(),
                  const SizedBox(height: 12),
                  
                  // Açıklama Başlığı
                  const Text(
                    'Ürün Açıklaması',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Açıklama Metni
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Sepete Ekle / Satın Al Butonu (Temsili)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Satın alma işlemi entegre edilmedi.'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_bag),
                      label: const Text(
                        'Sepete Ekle',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
