class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final int discountPercentage;
  final String category;
  final String imageUrl;
  final String storeId;
  final String storeName;
  final int? remainingQuantity;
  final bool isPriceFixed;
  final double rating;
  final bool isNew;
  
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice = 0,
    this.discountPercentage = 0,
    required this.category,
    required this.imageUrl,
    required this.storeId,
    required this.storeName,
    this.remainingQuantity,
    this.isPriceFixed = true,
    this.rating = 0,
    this.isNew = false,
  });
  
  factory Product.fromJson(Map<String, dynamic> json) {
    double price = double.parse(json['price'].toString());
    double originalPrice = json['originalPrice'] != null 
        ? double.parse(json['originalPrice'].toString()) 
        : price;
    int discountPercentage = 0;
    
    // Calculer le pourcentage de réduction si le prix original est supérieur au prix actuel
    if (originalPrice > price) {
      discountPercentage = ((originalPrice - price) / originalPrice * 100).round();
    }
    
    // Vérifier si le produit est nouveau (moins de 7 jours)
    bool isNew = false;
    if (json['createdAt'] != null) {
      final createdAt = DateTime.parse(json['createdAt'].toString());
      final now = DateTime.now();
      final difference = now.difference(createdAt);
      isNew = difference.inDays < 7;
    }
    
    return Product(
      id: json['id'].toString(),
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      price: price,
      originalPrice: originalPrice,
      discountPercentage: json['discountPercentage'] as int? ?? discountPercentage,
      category: json['category'] as String? ?? 'Uncategorized',
      imageUrl: json['imageUrl'] as String? ?? 'https://via.placeholder.com/150',
      storeId: json['storeId'].toString(),
      storeName: json['storeName'] as String? ?? 'Unknown Store',
      remainingQuantity: json['remainingQuantity'] as int?,
      isPriceFixed: json['isPriceFixed'] as bool? ?? true,
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : 0.0,
      isNew: json['isNew'] as bool? ?? isNew,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'discountPercentage': discountPercentage,
      'category': category,
      'imageUrl': imageUrl,
      'storeId': storeId,
      'storeName': storeName,
      'remainingQuantity': remainingQuantity,
      'isPriceFixed': isPriceFixed,
      'rating': rating,
      'isNew': isNew,
    };
  }
}
