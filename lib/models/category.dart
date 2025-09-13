class Category {
  final String id;
  final String name;
  final String imageUrl;
  final int productCount;
  final bool isPopular;
  final bool isNew;
  
  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.productCount = 0,
    this.isPopular = false,
    this.isNew = false,
  });
  
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'].toString(),
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String? ?? 'https://via.placeholder.com/150',
      productCount: json['productCount'] as int? ?? 0,
      isPopular: json['isPopular'] as bool? ?? false,
      isNew: json['isNew'] as bool? ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'productCount': productCount,
      'isPopular': isPopular,
      'isNew': isNew,
    };
  }
}
