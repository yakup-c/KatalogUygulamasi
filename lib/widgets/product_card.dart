import 'package:flutter/material.dart';
import '../models/product.dart';

/// GridView içerisinde her bir ürünü kart görünümünde listeleyen bileşen.
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onFavoriteToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Tasarım Felsefesi: Card widget'ı, gölge (elevation) ve yuvarlatılmış köşeler
    // sağlayarak içeriği görsel olarak gruplar ve öne çıkarır.
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias, // Görsellerin köşelerden taşmasını engeller.
      child: InkWell(
        // InkWell: Tıklama efekti (dalgalanma efekti) eklemek için kullanılır.
        // Felsefe: Kullanıcıya tıkladığına dair anında görsel geri bildirim verir.
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ürün Görseli ve Favori Butonu (Üst Üste)
            Expanded(
              child: Stack(
                children: [
                  // Ürün resmi
                  Container(
                    width: double.infinity,
                    color: Colors.grey[100],
                    child: Image.asset(
                      product.imageUrl,
                      fit: BoxFit.cover,
                      // Hata durumunda (resim yüklenemezse) gösterilecek arayüz
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 40,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                  // Kategori Etiketi
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        product.category,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ),
                  // Favori Butonu
                  // Felsefe: Stack (yığın) widget'ı sayesinde favori butonunu
                  // görselin sağ üst köşesine yerleştirebiliyoruz.
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          product.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: product.isFavorite ? Colors.red : Colors.grey,
                        ),
                        iconSize: 20,
                        onPressed: onFavoriteToggle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Ürün Bilgileri (Alt Kısım)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₺${product.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.primary,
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
