import 'dart:async';
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../services/mock_data.dart';
import '../services/cart_service.dart';
import '../utils/app_theme.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Product> featuredProducts;
  late List<Product> newProducts;
  late List<Product> recentDiscoveries;
  late List<Category> categories;
  late CartService cartService;
  
  // Images de bannière
  final List<String> bannerImages = [
    'images/images1.jpg',
    'images/images2.jpg',
    'images/images3.jpg',
  ];
  
  late PageController _bannerController;
  int _currentBannerIndex = 0;
  late Timer _bannerTimer;

  @override
  void initState() {
    super.initState();
    // Initialisation des données
    featuredProducts = MockData.getFeaturedProducts();
    newProducts = MockData.getNewProducts();
    recentDiscoveries = MockData.getRecentDiscoveries();
    categories = MockData.categories;
    cartService = CartService();
    
    // Initialisation du contrôleur de bannière
    _bannerController = PageController();
    
    // Timer pour changer automatiquement les images
    _bannerTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentBannerIndex < bannerImages.length - 1) {
        _currentBannerIndex++;
      } else {
        _currentBannerIndex = 0;
      }
      
      if (_bannerController.hasClients) {
        _bannerController.animateToPage(
          _currentBannerIndex,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }
  
  @override
  void dispose() {
    _bannerController.dispose();
    _bannerTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 0,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Image.asset(
            'images/madina.png',
            height: 40,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implémenter la recherche
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Implémenter les notifications
            },
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  // TODO: Navigation vers le panier
                  Navigator.of(context).pushNamed('/cart');
                },
              ),
              if (cartService.itemCount > 0)
                Positioned(
                  top: 5,
                  right: 5,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '${cartService.itemCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // TODO: Rafraîchir les données
        },
        child: ListView(
          children: [
            // Bannière principale
            _buildHeroBanner(),
            
            const SizedBox(height: AppTheme.spacing),
            
            // Statistiques
            _buildStats(),
            
            const SizedBox(height: AppTheme.spacing),
            
            // Catégories
            SectionTitle(
              title: 'Catégories',
              subtitle: 'Accès rapide aux principales catégories.',
              onSeeAllPressed: () {
                // TODO: Navigation vers toutes les catégories
              },
            ),
            _buildCategoriesGrid(),
            
            const SizedBox(height: AppTheme.spacing),
            
            // Produits Vedette
            SectionTitle(
              title: 'Produits Vedette',
              onSeeAllPressed: () {
                // TODO: Navigation vers tous les produits
              },
            ),
            _buildFeaturedProductsSlider(),
            
            const SizedBox(height: AppTheme.spacing),
            
            // Nouveaux Produits
            SectionTitle(
              title: 'Nouveaux Produits',
              onSeeAllPressed: () {
                // TODO: Navigation vers tous les produits
              },
            ),
            _buildNewProductsGrid(),
            
            const SizedBox(height: AppTheme.spacing),
            
            // Découvertes récentes
            SectionTitle(
              title: 'Découvertes récentes',
              subtitle: 'Un aperçu de notre catalogue complet',
              onSeeAllPressed: () {
                // TODO: Navigation vers tous les produits
              },
            ),
            _buildRecentDiscoveriesGrid(),
            
            const SizedBox(height: AppTheme.spacing),
            
            // Prêt à commencer
            _buildCallToAction(),
            
            const SizedBox(height: AppTheme.largeSpacing),
            
            // Footer
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  // Bannière principale
  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 12, offset: const Offset(0, 6)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Carrousel d'images
            PageView.builder(
              controller: _bannerController,
              itemCount: bannerImages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentBannerIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    // Image de fond
                    Image.asset(
                      bannerImages[index],
                      fit: BoxFit.cover,
                    ),
                    // Superposition de gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF2E7D32).withOpacity(0.9),
                            const Color(0xFF66BB6A).withOpacity(0.6),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            
            // Contenu de la bannière
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.eco_rounded, color: Colors.white, size: 38),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Bienvenue sur Madina",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Achetez et vendez des produits sur votre marketplace de référence en Guinée.",
                              style: TextStyle(color: Colors.white, height: 1.2),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Navigation vers les produits
                    },
                    icon: const Icon(Icons.shopping_bag_outlined, size: 16),
                    label: const Text("Explorer les produits"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2E7D32),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Indicateurs de page
            Positioned(
              bottom: 10,
              right: 16,
              child: Row(
                children: List.generate(
                  bannerImages.length,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(right: 5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentBannerIndex == index
                          ? Colors.white
                          : Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Statistiques
  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem('1000+', 'Produits disponibles'),
          ),
          Expanded(
            child: _buildStatItem('98%', 'Satisfaction'),
          ),
          Expanded(
            child: _buildStatItem('Sécurisées', 'Transactions'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppTheme.smallSpacing,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.secondaryTextColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Section des catégories
  Widget _buildCategoriesGrid() {
    return Container(
      height: 220, // Augmentation de la hauteur pour accommoder les images
      margin: const EdgeInsets.only(bottom: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            width: 120,
            margin: const EdgeInsets.only(right: 8),
            child: CategoryCard(
              category: category,
              onTap: () {
                Navigator.of(context).pushNamed(
                  '/category',
                  arguments: {
                    'categoryId': category.id,
                    'categoryName': category.name,
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Slider de produits vedettes
  Widget _buildFeaturedProductsSlider() {
    return SizedBox(
      height: 320,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.8),
        padEnds: true,
        itemCount: featuredProducts.length,
        itemBuilder: (context, index) {
          final product = featuredProducts[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ProductCard(
              product: product,
              onTap: () {
                // TODO: Navigation vers le détail du produit
              },
              onAddToCart: () {
                cartService.addItem(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} ajouté au panier'),
                    duration: const Duration(seconds: 2),
                    action: SnackBarAction(
                      label: 'Voir',
                      onPressed: () {
                        Navigator.of(context).pushNamed('/cart');
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Grille de nouveaux produits
  Widget _buildNewProductsGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: AppTheme.smallSpacing,
          mainAxisSpacing: AppTheme.smallSpacing,
        ),
        itemCount: newProducts.length > 4 ? 4 : newProducts.length, // Limiter à 4 produits
        itemBuilder: (context, index) {
          final product = newProducts[index];
          return ProductCard(
            product: product,
            onTap: () {
              // Navigation vers le détail du produit
              Navigator.of(context).pushNamed(
                '/product',
                arguments: product.id,
              );
            },
            onAddToCart: () {
              cartService.addItem(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product.name} ajouté au panier'),
                  duration: const Duration(seconds: 2),
                  action: SnackBarAction(
                    label: 'Voir',
                    onPressed: () {
                      Navigator.of(context).pushNamed('/cart');
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Grille de découvertes récentes
  Widget _buildRecentDiscoveriesGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: AppTheme.smallSpacing,
          mainAxisSpacing: AppTheme.smallSpacing,
        ),
        itemCount: recentDiscoveries.length > 6 ? 6 : recentDiscoveries.length, // Limiter à 6 produits
        itemBuilder: (context, index) {
          final product = recentDiscoveries[index];
          return ProductCard(
            product: product,
            onTap: () {
              // TODO: Navigation vers le détail du produit
            },
            onAddToCart: () {
              cartService.addItem(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product.name} ajouté au panier'),
                  duration: const Duration(seconds: 2),
                  action: SnackBarAction(
                    label: 'Voir',
                    onPressed: () {
                      Navigator.of(context).pushNamed('/cart');
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Call to Action
  Widget _buildCallToAction() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing),
      color: AppTheme.surfaceColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Prêt à commencer ?',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Rejoignez des milliers de clients satisfaits sur Madina',
            style: TextStyle(
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  // TODO: Navigation vers les produits
                },
                child: const Text('Commencer mes achats'),
              ),
              const SizedBox(width: AppTheme.spacing),
              OutlinedButton(
                onPressed: () {
                  // TODO: Navigation vers l'inscription
                },
                child: const Text('Créer un compte'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Footer
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing),
      color: AppTheme.primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Madina',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'E-commerce Guinée',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'La première plateforme e-commerce multi-vendeurs de Guinée. Découvrez des milliers de produits de qualité, vendus par des commerçants locaux de confiance.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Contact & Support',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          _buildContactItem(Icons.phone, 'Service Client', '+224 611270202'),
          const SizedBox(height: 8),
          _buildContactItem(Icons.email, 'Email', 'madinagn@taadou.com'),
          const SizedBox(height: 8),
          _buildContactItem(Icons.location_on, 'Adresse', 'Quartier Kaloum, Conakry, Guinée'),
          const SizedBox(height: 16),
          const Text(
            '© 2025 Madina. Tous droits réservés.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white60,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.white70,
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
