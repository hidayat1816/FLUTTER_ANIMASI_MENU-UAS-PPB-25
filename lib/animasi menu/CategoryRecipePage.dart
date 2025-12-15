import 'package:flutter/material.dart';
import 'package:flutter_animasi_menu/animasi%20menu/recipe_detail_page.dart';
import 'recipe_data.dart';

const Color brownText = Color(0xFF4E342E);
const Color accentBrown = Color(0xFF795548);

class CategoryRecipePage extends StatelessWidget {
  final String category;

  const CategoryRecipePage({super.key, required this.category, required String kategori});

  @override
  Widget build(BuildContext context) {
    final recipes = allRecipes.where((r) => r.kategori == category).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: AppBar(
        backgroundColor: accentBrown,
        foregroundColor: Colors.white,
        title: Text(category),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: recipes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return RecipeCard(recipe: recipes[index]);
          },
        ),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        /// 🔥 AMBIL DATA LENGKAP (ANTI KOSONG)
        final selectedRecipe = allRecipes.firstWhere(
          (r) => r.judul == recipe.judul,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipeDetailPage(
              recipeName: selectedRecipe.judul,
              imageUrl: selectedRecipe.image,
              ingredients: selectedRecipe.ingredients,
              steps: selectedRecipe.steps,
            ),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.network(recipe.image, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                recipe.judul,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: brownText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
