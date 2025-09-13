class Store {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final String coverImageUrl;
  final double rating;
  final int reviewCount;
  final String address;
  final String phone;
  final String email;
  final bool isVerified;
  
  Store({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    this.coverImageUrl = '',
    this.rating = 0.0,
    this.reviewCount = 0,
    this.address = '',
    this.phone = '',
    this.email = '',
    this.isVerified = false,
  });
  
  factory Store.fromJson(Map<String, dynamic> json) {
    return Store(
      id: json['id'].toString(),
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      logoUrl: json['logoUrl'] as String? ?? 'https://via.placeholder.com/150',
      coverImageUrl: json['coverImageUrl'] as String? ?? '',
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      address: json['address'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      isVerified: json['isVerified'] as bool? ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'logoUrl': logoUrl,
      'coverImageUrl': coverImageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'address': address,
      'phone': phone,
      'email': email,
      'isVerified': isVerified,
    };
  }
}
