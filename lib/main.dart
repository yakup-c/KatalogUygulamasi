import 'package:flutter/material.dart';
import 'screens/product_list_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tasarım Felsefesi: ThemeData ve ColorScheme.fromSeed ile tüm uygulamaya 
    // tutarlı ve modern bir renk paleti uyguluyoruz. Material 3 aktif edilmiştir.
    return MaterialApp(
      title: 'Mini Katalog Uygulaması',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        // Kartlar ve butonlar için yumuşak yuvarlatılmış köşeler
        cardTheme: CardThemeData(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      
      // Felsefe: Adlandırılmış Rotalar (Named Routes). 
      // Uygulama büyüdükçe sayfaların tek bir merkezden yönetilmesini sağlar.
      initialRoute: '/',
      routes: {
        '/': (context) => const ProductListScreen(),
        '/detail': (context) => const ProductDetailScreen(),
      },
    );
  }
}
