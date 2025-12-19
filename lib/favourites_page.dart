import 'package:flutter/material.dart';

class FavouritesPage extends StatelessWidget {
  final List<Map<String, String>> favourites;
  final Function(Map<String, String>) onRemove;

  const FavouritesPage({
    super.key,
    required this.favourites,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    // Empty State logic
    if (favourites.isEmpty) {
      return _buildEmptyState(context);
    }

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: _buildHeader(),
        ),

        // Summary Card
        SliverToBoxAdapter(
          child: _buildSummaryCard(),
        ),

        // Favourites List
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: isTablet
              ? SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 2.5,
            ),
            delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildFavouriteCard(context, index),
              childCount: favourites.length,
            ),
          )
              : SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildFavouriteCard(context, index),
              childCount: favourites.length,
            ),
          ),
        ),

        // Checkout Section
        SliverToBoxAdapter(
          child: _buildCheckoutSection(context),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 100),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.favorite_border_rounded, size: 80, color: Colors.grey),
          const SizedBox(height: 24),
          const Text(
            'No Favourites Yet!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2D3436)),
          ),
          const SizedBox(height: 12),
          const Text(
            'Start adding your favorite food items\nby tapping the heart icon',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.grey, height: 1.5),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              // Navigator logic yahan aayega agar parent se trigger karna ho
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.restaurant_menu),
            label: const Text('Explore Menu'),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE74C3C), Color(0xFFFF6B6B)],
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
                const Text('My Favourites', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${favourites.length} items saved', style: TextStyle(color: Colors.white.withOpacity(0.9))),
              ],
            ),
          ),
          const Icon(Icons.favorite, color: Colors.white, size: 40),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    double total = 0;
    for (var item in favourites) {
      String priceStr = item['price']!.replaceAll(RegExp(r'[^0-9]'), '');
      total += double.tryParse(priceStr) ?? 0;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem(Icons.shopping_bag_outlined, '${favourites.length}', 'Items', const Color(0xFF6C5CE7)),
          _buildSummaryItem(Icons.monetization_on_outlined, '₨ ${total.toStringAsFixed(0)}', 'Total', const Color(0xFF00B894)),
          _buildSummaryItem(Icons.local_offer_outlined, '10%', 'Discount', const Color(0xFFFF6B35)),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildFavouriteCard(BuildContext context, int index) {
    final item = favourites[index];
    return Dismissible(
      key: Key(item['name']!),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) => onRemove(item),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(item['image']!, width: 60, height: 60, fit: BoxFit.cover),
          ),
          title: Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(item['price']!, style: const TextStyle(color: Color(0xFFFF6B35), fontWeight: FontWeight.bold)),
          trailing: IconButton(
            icon: const Icon(Icons.close, color: Colors.grey),
            onPressed: () => _showDeleteConfirmation(context, item),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckoutSection(BuildContext context) {
    double total = 0;
    for (var item in favourites) {
      String priceStr = item['price']!.replaceAll(RegExp(r'[^0-9]'), '');
      total += double.tryParse(priceStr) ?? 0;
    }
    double discount = total * 0.1;
    double finalTotal = total - discount;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          _buildPriceRow('Subtotal', '₨ ${total.toStringAsFixed(0)}', Colors.black),
          _buildPriceRow('Discount (10%)', '- ₨ ${discount.toStringAsFixed(0)}', Colors.green),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('₨ ${finalTotal.toStringAsFixed(0)}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFFF6B35))),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Proceed to Checkout'),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Map<String, String> item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Item?'),
        content: Text('Remove "${item['name']}" from favourites?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(onPressed: () { onRemove(item); Navigator.pop(context); }, child: const Text('Remove', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }
}