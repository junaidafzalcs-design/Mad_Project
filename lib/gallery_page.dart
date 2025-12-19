import 'package:flutter/material.dart';

class GalleryPage extends StatefulWidget {
  final Function(Map<String, String>) onToggleFavourite;
  final List<Map<String, String>> favourites;

  const GalleryPage({
    super.key,
    required this.onToggleFavourite,
    required this.favourites,
  });

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  String _selectedCategory = 'All';

  final List<String> categories = ['All', 'Burgers', 'Pizza', 'Biryani', 'Desserts', 'Drinks'];

  final List<Map<String, String>> items = [
    {'image': 'assets/images/pic1.jpg', 'name': 'Burger Deluxe', 'price': '₨ 600', 'desc': 'Juicy beef patty with cheese', 'category': 'Burgers', 'rating': '4.8'},
    {'image': 'assets/images/pic2.jpg', 'name': 'Margherita Pizza', 'price': '₨ 850', 'desc': 'Classic cheese & tomato', 'category': 'Pizza', 'rating': '4.9'},
    {'image': 'assets/images/pic3.jpg', 'name': 'Chicken Biryani', 'price': '₨ 650', 'desc': 'Aromatic spiced rice', 'category': 'Biryani', 'rating': '4.7'},
    {'image': 'assets/images/pic zb.jpg', 'name': 'Zinger Burger', 'price': '₨ 550', 'desc': 'Crispy chicken fillet', 'category': 'Burgers', 'rating': '4.6'},
    {'image': 'assets/images/pic pproni.jpg', 'name': 'Pepperoni Pizza', 'price': '₨ 950', 'desc': 'Loaded with pepperoni', 'category': 'Pizza', 'rating': '4.8'},
    {'image': 'assets/images/pic mb.jpg', 'name': 'Mutton Biryani', 'price': '₨ 850', 'desc': 'Premium mutton pieces', 'category': 'Biryani', 'rating': '4.9'},
    {'image': 'assets/images/pic6.jpg', 'name': 'Chocolate Cake', 'price': '₨ 450', 'desc': 'Rich & creamy', 'category': 'Desserts', 'rating': '4.7'},
    {'image': 'assets/images/pic ms.jpg', 'name': 'Mango Shake', 'price': '₨ 250', 'desc': 'Fresh mango blend', 'category': 'Drinks', 'rating': '4.5'},
  ];

  List<Map<String, String>> get filteredItems {
    if (_selectedCategory == 'All') return items;
    return items.where((item) => item['category'] == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isDesktop = screenWidth > 1024;

    int crossAxisCount = 2;
    if (isTablet) crossAxisCount = 3;
    if (isDesktop) crossAxisCount = 4;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: _buildHeader()),
        SliverToBoxAdapter(child: _buildCategoryFilter()),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${filteredItems.length} items found',
                  style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.sort, size: 18, color: Colors.grey),
                      SizedBox(width: 4),
                      Text('Sort', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final item = filteredItems[index];
                final bool isFav = widget.favourites.any((fav) => fav['name'] == item['name']);
                return _buildFoodCard(item, isFav, index);
              },
              childCount: filteredItems.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.orange, Colors.deepOrange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Food Gallery',
                  style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Explore our delicious menu',
                  style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.restaurant_menu, color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFF6B35) : Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected ? const Color(0xFFFF6B35) : Colors.grey.shade300,
                ),
                boxShadow: isSelected
                    ? [BoxShadow(color: const Color(0xFFFF6B35).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))]
                    : null,
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFoodCard(Map<String, String> item, bool isFav, int index) {
    return GestureDetector(
      onTap: () => _showFoodDetails(item, isFav),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.asset(
                      item['image']!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey.shade200,
                        child: const Center(child: Icon(Icons.fastfood, size: 50, color: Colors.grey)),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        widget.onToggleFavourite(item);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isFav ? Colors.red : Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.white : Colors.red,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(item['desc']!, style: const TextStyle(color: Colors.grey, fontSize: 12), maxLines: 1),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item['price']!, style: const TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.bold, fontSize: 16)),
                        const Icon(Icons.add_circle, color: Color(0xFFFF6B35)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFoodDetails(Map<String, String> item, bool isFav) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            Container(margin: const EdgeInsets.only(top: 12), width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.asset(item['image']!, height: 200, width: double.infinity, fit: BoxFit.cover)),
                    const SizedBox(height: 24),
                    Text(item['name']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(item['price']!, style: const TextStyle(fontSize: 22, color: Color(0xFFFF6B35), fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Text(item['desc']!, style: const TextStyle(color: Colors.grey, fontSize: 16)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}