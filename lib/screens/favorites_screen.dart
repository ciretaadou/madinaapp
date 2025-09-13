import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/favorites_service.dart';
import '../services/cart_service.dart';
import '../utils/app_theme.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';
import '../widgets/common/logo_app_bar.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesService _favoritesService = FavoritesService();
  final CartService _cartService = CartService();
  
  List<Product> get _favoriteProducts => _favoritesService.items;

  @override
  void initState() {
    super.initState();
    // Les favoris sont gérés par le service FavoritesService
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LogoAppBar(
        title: 'Mes Favoris',
        actions: [
          if (_favoriteProducts.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Effacer tous les favoris ?'),
                    content: const Text(
                        'Voulez-vous vraiment supprimer tous vos favoris ?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Annuler'),
                      ),
                      TextButton(
                        onPressed: () {
                          _favoritesService.clear();
                          setState(() {});
                          Navigator.pop(context);
                        },
                        child: const Text('Effacer'),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: _favoriteProducts.isEmpty
          ? _buildEmptyFavorites()
          : RefreshIndicator(
              onRefresh: () async {
                // TODO: Rafraîchir les favoris
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppTheme.spacing),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      title: 'Mes Produits Favoris',
                      subtitle:
                          'Les produits que vous avez ajoutés à vos favoris',
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: AppTheme.smallSpacing,
                        mainAxisSpacing: AppTheme.smallSpacing,
                      ),
                      itemCount: _favoriteProducts.length,
                      itemBuilder: (context, index) {
                        final product = _favoriteProducts[index];
                        return Dismissible(
                          key: Key(product.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            color: Colors.red,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (direction) {
                            final removedProduct = product;
                            _favoritesService.toggleFavorite(removedProduct);
                            setState(() {});
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('${product.name} retiré des favoris'),
                                action: SnackBarAction(
                                  label: 'Annuler',
                                  onPressed: () {
                                    _favoritesService.toggleFavorite(product);
                                    setState(() {});
                                  },
                                ),
                              ),
                            );
                          },
                          child: ProductCard(
                            product: product,
                            onTap: () {
                              // TODO: Navigation vers le détail du produit
                            },
                            onAddToCart: () {
                              // Ajouter au panier
                              _cartService.addItem(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('${product.name} ajouté au panier'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildEmptyFavorites() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun favori',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ajoutez des produits à vos favoris pour les retrouver facilement',
            style: TextStyle(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // TODO: Navigation vers la page d'accueil ou de catalogue
            },
            child: const Text('Explorer les produits'),
          ),
        ],
      ),
    );
  }
}
