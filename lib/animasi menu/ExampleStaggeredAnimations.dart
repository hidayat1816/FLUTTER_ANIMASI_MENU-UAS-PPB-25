import 'package:flutter/material.dart';
import 'package:flutter_animasi_menu/animasi%20menu/MenuRecipe.dart';
import 'package:flutter_animasi_menu/animasi%20menu/recipe_detail_page.dart';
import 'package:flutter_animasi_menu/animasi%20menu/recipe_data.dart';

class ExampleStaggeredAnimations extends StatefulWidget {
  const ExampleStaggeredAnimations({super.key});

  @override
  State<ExampleStaggeredAnimations> createState() =>
      _ExampleStaggeredAnimationsState();
}

class _ExampleStaggeredAnimationsState extends State<ExampleStaggeredAnimations>
    with SingleTickerProviderStateMixin {
  late AnimationController _drawerSlideController;

  @override
  void initState() {
    super.initState();
    _drawerSlideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
  }

  @override
  void dispose() {
    _drawerSlideController.dispose();
    super.dispose();
  }

  bool _isDrawerClosed() => _drawerSlideController.value == 0.0;

  void _toggleDrawer() {
    if (_drawerSlideController.isCompleted) {
      _drawerSlideController.reverse();
    } else {
      _drawerSlideController.forward();
    }
  }

  List<Recipe> _rekomendasiHorizontal() {
    return [
      ...allRecipes.where((r) => r.kategori == 'Makanan').take(2),
      ...allRecipes.where((r) => r.kategori == 'Dessert').take(2),
      ...allRecipes.where((r) => r.kategori == 'Minuman').take(2),
      ...allRecipes.where((r) => r.kategori == 'Vegetarian').take(2),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final rekomendasi = _rekomendasiHorizontal();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      appBar: _buildAppBar(),
      body: Stack(children: [_buildContent(rekomendasi), _buildDrawer()]),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFFFFF8E7),
      elevation: 0,
      leading: IconButton(
        icon: AnimatedIcon(
          icon: AnimatedIcons.menu_close,
          progress: _drawerSlideController,
          color: const Color(0xFF4E342E),
        ),
        onPressed: _toggleDrawer,
      ),
      title: const Text(
        'Buku Masak',
        style: TextStyle(
          color: Color(0xFF4E342E),
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
    );
  }

  Widget _buildContent(List<Recipe> rekomendasi) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _heroCard(),
            const SizedBox(height: 16),
            _categoryButton(),
            const SizedBox(height: 16),
            const Text(
              'Rekomendasi dari Setiap Kategori',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4E342E),
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: rekomendasi.length,
                itemBuilder: (context, index) {
                  final recipe = rekomendasi[index];
                  return _kategoriCard(recipe);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.brown.withOpacity(0.08), blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cara termudah untuk mengatur resep Anda',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4E342E),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Jelajahi resep pilihan dan simpan favorit Anda.',
                  style: TextStyle(color: Color(0xFF6D4C41)),
                ),
              ],
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
              width: 110,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.category, color: Colors.white),
        label: const Text(
          'Lihat Kategori',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF795548),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => _drawerSlideController.forward(),
      ),
    );
  }

  Widget _kategoriCard(Recipe recipe) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipeDetailPage(
              recipeName: recipe.judul,
              imageUrl: recipe.image,
              ingredients: recipe.ingredients,
              steps: recipe.steps,
            ),
          ),
        );
      },
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          image: DecorationImage(
            image: NetworkImage(recipe.image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black54, Colors.transparent],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                recipe.kategori,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Text(
                recipe.judul,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return AnimatedBuilder(
      animation: _drawerSlideController,
      builder: (context, child) {
        return FractionalTranslation(
          translation: Offset(-1 + _drawerSlideController.value, 0),
          child: _isDrawerClosed()
              ? const SizedBox()
              : MenuRecipe(onClose: () => _drawerSlideController.reverse()),
        );
      },
    );
  }
}
