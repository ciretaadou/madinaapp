import '../models/category.dart';
import '../models/product.dart';
import '../models/store.dart';

class MockData {
  // Liste des catégories
  static List<Category> categories = [
    Category(
      id: '1',
      name: 'Véhicules',
      imageUrl: 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d',
      productCount: 2,
      isPopular: true,
    ),
    Category(
      id: '2',
      name: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853',
      productCount: 11,
      isNew: true,
    ),
    Category(
      id: '3',
      name: 'Immobilier & Habitat',
      imageUrl: 'https://images.unsplash.com/photo-1570129477492-45c003edd2be',
      productCount: 0,
    ),
    Category(
      id: '4',
      name: 'Téléphones & Accessoires',
      imageUrl: 'https://images.unsplash.com/photo-1565849904461-04a58ad377e0',
      productCount: 0,
    ),
    Category(
      id: '5',
      name: 'Mode & Vêtements',
      imageUrl: 'https://images.unsplash.com/photo-1479064555552-3ef4979f8908',
      productCount: 1,
    ),
    Category(
      id: '6',
      name: 'Électroménager',
      imageUrl: 'https://images.unsplash.com/photo-1556911220-bff31c812dba',
      productCount: 1,
    ),
    Category(
      id: '7',
      name: 'Superette',
      imageUrl: 'https://images.unsplash.com/photo-1543168256-418811576931',
      productCount: 0,
    ),
  ];

  // Liste des boutiques
  static List<Store> stores = [
    Store(
      id: '10',
      name: 'Taadou Boutique',
      description: 'Spécialiste en produits informatiques de qualité',
      logoUrl: 'https://via.placeholder.com/150',
    ),
    Store(
      id: '22',
      name: 'Tout Pour Vous',
      description: 'Tous vos produits préférés en un seul endroit',
      logoUrl: 'https://via.placeholder.com/150',
    ),
    Store(
      id: '18',
      name: 'Diawlèko Tech',
      description: 'Les meilleurs ordinateurs aux meilleurs prix',
      logoUrl: 'https://via.placeholder.com/150',
    ),
    Store(
      id: '9',
      name: 'Sam Electronic',
      description: 'Votre partenaire électronique de confiance',
      logoUrl: 'https://via.placeholder.com/150',
    ),
    Store(
      id: '6',
      name: 'Riams Riams',
      description: 'Le spécialiste automobile',
      logoUrl: 'https://via.placeholder.com/150',
    ),
  ];

  // Liste des produits
  static List<Product> products = [
    Product(
      id: '1',
      name: 'HP 840 G6',
      description: 'Ordinateur portable professionnel HP 840 G6',
      price: 3500000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1542393545-10f5cde2c810',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '2',
      name: 'Mac Book Pro',
      description: 'Ordinateur portable Apple MacBook Pro',
      price: 6000000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '3',
      name: 'Sac à dos',
      description: 'Sac à dos élégant et pratique',
      price: 280000,
      category: 'Mode & Vêtements',
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62',
      storeId: '22',
      storeName: 'Tout Pour Vous',
      remainingQuantity: 5,
      isPriceFixed: true,
    ),
    Product(
      id: '4',
      name: 'Mixeur',
      description: 'Mixeur électrique pour cuisine',
      price: 300000,
      category: 'Électroménager',
      imageUrl: 'https://images.unsplash.com/photo-1525103504173-8dc1582c7430',
      storeId: '22',
      storeName: 'Tout Pour Vous',
      remainingQuantity: 5,
      isPriceFixed: true,
    ),
    Product(
      id: '5',
      name: 'Mazda',
      description: 'Voiture Mazda en excellent état',
      price: 29000000,
      category: 'Véhicules',
      imageUrl: 'https://images.unsplash.com/photo-1555215695-3004980ad54e',
      storeId: '22',
      storeName: 'Tout Pour Vous',
      remainingQuantity: 1,
      isPriceFixed: true,
    ),
    Product(
      id: '6',
      name: 'Support Pour PC',
      description: 'Support ergonomique pour ordinateur portable',
      price: 100000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '7',
      name: 'Souris',
      description: 'Souris sans fil ergonomique',
      price: 200000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '8',
      name: 'Lenovo Yoga',
      description: 'Ordinateur portable convertible Lenovo Yoga',
      price: 2800000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1585247226801-bc613c441316',
      storeId: '18',
      storeName: 'Diawlèko Tech',
      isPriceFixed: true,
    ),
    Product(
      id: '9',
      name: 'Ordinateur',
      description: 'Ordinateur de bureau puissant',
      price: 2500000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1547082299-de196ea013d6',
      storeId: '9',
      storeName: 'Sam Electronic',
      isPriceFixed: true,
    ),
    Product(
      id: '10',
      name: 'Hp 830 g7',
      description: 'Ordinateur portable professionnel HP 830 G7',
      price: 3800000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1588702547919-26089e690ecc',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '11',
      name: 'Hp 830 G8',
      description: 'Ordinateur portable professionnel HP 830 G8',
      price: 4500000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '12',
      name: 'Ram DDR4',
      description: 'Mémoire vive DDR4 pour ordinateur',
      price: 280000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1562976540-1502c2145186',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '13',
      name: 'Disque',
      description: 'Disque dur SSD haute performance',
      price: 370000,
      category: 'Informatique & High-Tech',
      imageUrl: 'https://images.unsplash.com/photo-1597838816882-4435b1977fbe',
      storeId: '10',
      storeName: 'Taadou Boutique',
      isPriceFixed: true,
    ),
    Product(
      id: '14',
      name: 'Vrai',
      description: 'Véhicule de luxe en parfait état',
      price: 30000000,
      category: 'Véhicules',
      imageUrl: 'https://images.unsplash.com/photo-1550355291-bbee04a92027',
      storeId: '6',
      storeName: 'Riams Riams',
      remainingQuantity: 3,
      isPriceFixed: true,
    ),
  ];

  // Obtenir les produits vedettes
  static List<Product> getFeaturedProducts() {
    return products.take(3).toList();
  }
  
  // Obtenir les nouveaux produits
  static List<Product> getNewProducts() {
    return products.take(10).toList();
  }
  
  // Obtenir les découvertes récentes
  static List<Product> getRecentDiscoveries() {
    return products.sublist(0, 8);
  }
  
  // Obtenir les produits par catégorie
  static List<Product> getProductsByCategory(String categoryId) {
    final categoryName = categories.firstWhere((c) => c.id == categoryId).name;
    return products.where((p) => p.category == categoryName).toList();
  }
  
  // Obtenir les produits par boutique
  static List<Product> getProductsByStore(String storeId) {
    return products.where((p) => p.storeId == storeId).toList();
  }
  
  // Obtenir un produit par ID
  static Product? getProductById(String id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
