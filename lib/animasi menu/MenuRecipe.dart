import 'package:flutter/material.dart';
import 'package:flutter_animasi_menu/animasi%20menu/CategoryRecipePage.dart';
import 'recipe_detail_page.dart';

// warna tema
const Color cream = Color(0xFFFFF8E7);
const Color brownText = Color(0xFF4E342E);
const Color accentBrown = Color(0xFF795548);

class MenuRecipe extends StatefulWidget {
  final VoidCallback onClose;

  const MenuRecipe({super.key, required this.onClose});

  @override
  State<MenuRecipe> createState() => _MenuRecipeState();
}

class _MenuRecipeState extends State<MenuRecipe>
    with SingleTickerProviderStateMixin {
  static const _menuTitles = ['Makanan', 'Minuman', 'Dessert', 'Vegetarian'];

  static const _initialDelayTime = Duration(milliseconds: 50);
  static const _itemSlideTime = Duration(milliseconds: 250);
  static const _staggerTime = Duration(milliseconds: 50);
  static const _buttonDelayTime = Duration(milliseconds: 150);
  static const _buttonTime = Duration(milliseconds: 500);

  final _animationDuration =
      _initialDelayTime +
      (_staggerTime * _menuTitles.length) +
      _buttonDelayTime +
      _buttonTime;

  late AnimationController _staggeredController;
  final List<Interval> _itemSlideIntervals = [];
  late Interval _buttonInterval;

  @override
  void initState() {
    super.initState();
    _createAnimationIntervals();
    _staggeredController = AnimationController(
      vsync: this,
      duration: _animationDuration,
    )..forward();
  }

  void _createAnimationIntervals() {
    for (var i = 0; i < _menuTitles.length; i++) {
      final start = _initialDelayTime + (_staggerTime * i);
      final end = start + _itemSlideTime;
      _itemSlideIntervals.add(
        Interval(
          start.inMilliseconds / _animationDuration.inMilliseconds,
          end.inMilliseconds / _animationDuration.inMilliseconds,
        ),
      );
    }

    final buttonStart =
        Duration(milliseconds: _menuTitles.length * 50) + _buttonDelayTime;
    final buttonEnd = buttonStart + _buttonTime;

    _buttonInterval = Interval(
      buttonStart.inMilliseconds / _animationDuration.inMilliseconds,
      buttonEnd.inMilliseconds / _animationDuration.inMilliseconds,
    );
  }

  @override
  void dispose() {
    _staggeredController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: cream,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Menu Kategori',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: brownText,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ..._buildListItems(),
              const Spacer(),
              _buildBackButton(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildListItems() {
    return List.generate(_menuTitles.length, (i) {
      return AnimatedBuilder(
        animation: _staggeredController,
        builder: (context, child) {
          final percent = Curves.easeOut.transform(
            _itemSlideIntervals[i].transform(_staggeredController.value),
          );

          return Opacity(
            opacity: percent,
            child: Transform.translate(
              offset: Offset((1 - percent) * 150, 0),
              child: child,
            ),
          );
        },
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    CategoryRecipePage(category: _menuTitles[i], kategori: ''),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.all(10),
            child: Text(
              _menuTitles[i],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: brownText,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildBackButton() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: AnimatedBuilder(
        animation: _staggeredController,
        builder: (context, child) {
          final percent = Curves.elasticOut.transform(
            _buttonInterval.transform(_staggeredController.value),
          );

          return Opacity(
            opacity: percent.clamp(0, 1),
            child: Transform.scale(scale: percent * 0.5 + 0.5, child: child),
          );
        },
        child: SizedBox(
          width: double.infinity, // 🔥 INI KUNCINYA
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: accentBrown,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: widget.onClose,
            child: const Text(
              'Kembali ke Beranda',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
