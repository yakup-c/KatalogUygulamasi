/// Mini Katalog uygulamasındaki her bir ürünü temsil eden veri modeli.
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool isFavorite;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isFavorite = false,
  });

  /// JSON verisinden Dart nesnesi üretmek için kullanılan factory kurucusu (Deserialization).
  ///
  /// Bu metod, ham JSON haritasını (Map) alıp bir [Product] nesnesine dönüştürür.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  /// Dart nesnesini JSON verisine dönüştürmek için kullanılan metod (Serialization).
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'isFavorite': isFavorite,
    };
  }

  /// Nesnenin kopyasını oluştururken bazı alanları güncellememizi sağlayan yardımcı fonksiyon.
  ///
  /// Flutter'da durum yönetimi (State Management) yaparken nesneleri doğrudan değiştirmek yerine (mutable),
  /// yeni bir kopyasını oluşturup o şekilde güncellemek (immutable) en iyi pratiklerden biridir.
  Product copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    bool? isFavorite,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
