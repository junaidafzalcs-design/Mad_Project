import 'package:flutter/material.dart';
import 'home_page.dart';
import 'gallery_page.dart';
import 'contact_page.dart';
import 'favourites_page.dart';

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> with TickerProviderStateMixin {
  int _selectedPage = 0;
  final List<String> _pageTitles = ['Home', 'Food Gallery', 'Contact Us', 'My Favourites'];
  final List<Map<String, String>> _favourites = [];

  // Favourites ko add ya remove karne ka function
  void _toggleFavourite(Map<String, String> item) {
    setState(() {
      final existingIndex = _favourites.indexWhere(
            (fav) => fav['name'] == item['name'],
      );
      if (existingIndex != -1) {
        _favourites.removeAt(existingIndex);
      } else {
        _favourites.add(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 1024;

    final List<Widget> pages = [
      HomePage(onExploreMenu: () {
        setState(() {
          _selectedPage = 1; // Gallery page par jump karne ke liye
        });
      }),
      GalleryPage(onToggleFavourite: _toggleFavourite, favourites: _favourites),
      const ContactPage(),
      FavouritesPage(favourites: _favourites, onRemove: _toggleFavourite),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: _buildAppBar(isDesktop),
      drawer: isDesktop ? null : _buildDrawer(),
      body: Row(
        children: [
          if (isDesktop) _buildSideNavigation(),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Container(
                key: ValueKey<int>(_selectedPage),
                child: pages[_selectedPage],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isDesktop ? null : _buildBottomNav(),
      floatingActionButton: _selectedPage == 1 && _favourites.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: () => setState(() => _selectedPage = 3),
        backgroundColor: const Color(0xFFFF6B35),
        icon: const Icon(Icons.favorite, color: Colors.white),
        label: Text(
          '${_favourites.length} Items',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      )
          : null,
    );
  }

  PreferredSizeWidget _buildAppBar(bool isDesktop) {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF6B35), Color(0xFFFF8E53)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.restaurant_menu, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Text(
            _pageTitles[_selectedPage],
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () => _showSearchDialog(),
          icon: const Icon(Icons.search_rounded),
        ),
        IconButton(
          onPressed: () => setState(() => _selectedPage = 3),
          icon: Badge(
            label: Text('${_favourites.length}'),
            isLabelVisible: _favourites.isNotEmpty,
            child: const Icon(Icons.favorite_rounded),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSideNavigation() {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
      ),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Icon(Icons.restaurant, size: 48, color: Color(0xFFFF6B35)),
          const SizedBox(height: 10),
          const Text('Laiba Food Gallery', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 30),
          _buildSideNavItem(Icons.home_rounded, 'Home', 0),
          _buildSideNavItem(Icons.grid_view_rounded, 'Gallery', 1),
          _buildSideNavItem(Icons.contact_support_rounded, 'Contact', 2),
          _buildSideNavItem(Icons.favorite_rounded, 'Favourites', 3),
        ],
      ),
    );
  }

  Widget _buildSideNavItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon, color: _selectedPage == index ? const Color(0xFFFF6B35) : Colors.grey),
      title: Text(title, style: TextStyle(color: _selectedPage == index ? const Color(0xFFFF6B35) : Colors.black)),
      onTap: () => setState(() => _selectedPage = index),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFFF6B35)),
            accountName: const Text('Laiba Food Gallery', style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text('Delicious & Fresh'),
            currentAccountPicture: const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.restaurant, color: Color(0xFFFF6B35))),
          ),
          _drawerItem(Icons.home_rounded, 'Home', 0),
          _drawerItem(Icons.grid_view_rounded, 'Gallery', 1),
          _drawerItem(Icons.contact_support_rounded, 'Contact', 2),
          _drawerItem(Icons.favorite_rounded, 'Favourites', 3),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon, color: _selectedPage == index ? const Color(0xFFFF6B35) : Colors.grey),
      title: Text(title, style: TextStyle(fontWeight: _selectedPage == index ? FontWeight.bold : FontWeight.normal)),
      onTap: () {
        setState(() => _selectedPage = index);
        Navigator.pop(context);
      },
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedPage,
      onTap: (index) => setState(() => _selectedPage = index),
      selectedItemColor: const Color(0xFFFF6B35),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Gallery'),
        BottomNavigationBarItem(icon: Icon(Icons.contact_support_rounded), label: 'Contact'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_rounded), label: 'Favourites'),
      ],
    );
  }

  void _showSearchDialog() {
    showSearch(context: context, delegate: FoodSearchDelegate());
  }
}

// Search functionality ke liye yeh class zaroori hai
class FoodSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) => [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];
  @override
  Widget? buildLeading(BuildContext context) => IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));
  @override
  Widget buildResults(BuildContext context) => Center(child: Text('Results for "$query"'));
  @override
  Widget buildSuggestions(BuildContext context) => const Center(child: Text('Search food...'));
}