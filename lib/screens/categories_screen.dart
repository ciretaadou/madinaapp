import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/mock_data.dart';
import '../utils/app_theme.dart';
import '../widgets/category_card.dart';
import '../widgets/section_title.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late List<Category> categories;

  @override
  void initState() {
    super.initState();
    categories = MockData.categories;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catégories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implémenter la recherche
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // TODO: Rafraîchir les données
        },
        child: ListView(
          children: [
            const SizedBox(height: AppTheme.spacing),
            
            SectionTitle(
              title: 'Toutes les catégories',
              subtitle: 'Découvrez tous nos produits par catégorie',
            ),
            
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacing),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: AppTheme.smallSpacing,
                  mainAxisSpacing: AppTheme.smallSpacing,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return CategoryCard(
                    category: category,
                    onTap: () {
                      // TODO: Navigation vers les produits de cette catégorie
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
