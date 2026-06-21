import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:example_app/main.dart';

void main() {
  // Test ortamını hazırla
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Katalog uygulamasi yuklenme ve listeleme duman testi', (WidgetTester tester) async {
    // 1. Mock JSON verisi hazırla
    const String mockProductsJson = '''
    [
      {
        "id": 1,
        "name": "Kablosuz Kulaklık",
        "description": "Test açıklaması",
        "price": 1299.99,
        "imageUrl": "assets/images/wireless_headphones.png",
        "category": "Elektronik",
        "isFavorite": false
      }
    ]
    ''';

    // 2. Flutter'ın yerel dosya kanalını taklit et (Mock flutter/assets channel)
    // Böylece test çalışırken asıl diske gitmeden hazırladığımız sahte veriyi okur.
    tester.binding.defaultBinaryMessenger.setMockMessageHandler(
      'flutter/assets',
      (ByteData? message) async {
        if (message == null) return null;
        final String key = utf8.decode(message.buffer.asUint8List());
        if (key.contains('assets/products.json')) {
          final List<int> encoded = utf8.encode(mockProductsJson);
          return ByteData.view(Uint8List.fromList(encoded).buffer);
        }
        return null;
      },
    );

    // 3. Uygulamayı başlat
    await tester.pumpWidget(const MyApp());

    // 4. İlk başta yükleme simgesinin göründüğünü doğrula (isLoading = true)
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // 5. Asenkron işlemlerin bitmesini ve arayüzün güncellenmesini bekle
    await tester.pumpAndSettle();

    // 6. Başlığın ve ürün adının ekranda doğru şekilde listelendiğini doğrula
    expect(find.text('Mini Katalog'), findsOneWidget);
    expect(find.text('Kablosuz Kulaklık'), findsOneWidget);
    expect(find.text('₺1299.99'), findsOneWidget);
  });
}
