import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;
  
  const CategoryCard({
    Key? key,
    required this.category,
    required this.onTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4), // Ajouter un peu de padding
        child: Column(
          mainAxisSize: MainAxisSize.min, // Utiliser le minimum d'espace vertical nécessaire
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                // Image de catégorie dans un cercle
                Container(
                  width: 65, // Réduire davantage la taille
                  height: 65, // Réduire davantage la taille
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.network(
                      category.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.indigo.withOpacity(0.1),
                          child: const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback if image can't be loaded
                        return Container(
                          color: Colors.indigo.withOpacity(0.1),
                          child: const Icon(
                            Icons.broken_image,
                            size: 24, // Réduire la taille
                            color: Colors.indigo,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                
                // Badges
                if (category.isNew || category.isPopular)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: category.isPopular
                            ? const Color(0xFFFF9800) // Orange
                            : const Color(0xFF2196F3), // Bleu
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      transform: Matrix4.rotationZ(0.1),
                      child: Text(
                        category.isPopular ? 'SOLD' : 'NEW',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            
            const SizedBox(height: 6), // Réduire l'espacement
            
            // Nom de la catégorie
            Text(
              category.name,
              style: const TextStyle(
                fontSize: 13, // Réduire légèrement la taille
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            
            // Nombre de produits
            Text(
              '${category.productCount} produits',
              style: TextStyle(
                fontSize: 11, // Réduire légèrement la taille
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 6), // Réduire l'espacement
            
            // Bouton Explorer
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.indigo.withOpacity(0.3)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), // Réduire le padding
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Explorer',
                    style: TextStyle(
                      fontSize: 11, // Réduire légèrement la taille
                      color: Colors.indigo[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.arrow_forward,
                    size: 10, // Réduire la taille
                    color: Colors.indigo[700],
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
