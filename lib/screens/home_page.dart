import 'package:cafeteriapancho/providers/cart_provider.dart';
import 'package:cafeteriapancho/screens/category_page.dart';
import 'package:cafeteriapancho/utils/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cafetería Pancho"),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) => Badge(
              label: Text(cart.totalItemsInCart.toString()),
              isLabelVisible: cart.items.isNotEmpty,
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.pushNamed(context, '/cart'),
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menú Principal', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(leading: const Icon(Icons.home), title: const Text('Inicio'), onTap: () => Navigator.pushNamed(context, '/inicio')),
            ListTile(leading: const Icon(Icons.settings), title: const Text('Configuración'), onTap: () => Navigator.pushNamed(context, '/configuracion')),
            ListTile(leading: const Icon(Icons.person), title: const Text('Perfil'), onTap: () => Navigator.pushNamed(context, '/perfil')),
            ListTile(leading: const Icon(Icons.contacts), title: const Text('Contactos'), onTap: () => Navigator.pushNamed(context, '/contactos')),
            const Divider(),
            ListTile(leading: const Icon(Icons.exit_to_app), title: const Text('Salir'), onTap: () => showExitConfirmationDialog(context)),
          ],
        ),
      ),
      // --- CUERPO REDISEÑADO CON LISTVIEWS ---
      body: ListView(
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Explora Nuestro Menú', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ),

          // --- LISTVIEW HORIZONTAL PARA PROMOCIONES ---
          _buildSectionHeader('🔥 Promociones del Día'),
          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: const <Widget>[
                _PromotionCard(title: 'Latte + Pastel', price: '\$80', color: Colors.brown),
                _PromotionCard(title: 'Chilaquiles 2x1', price: '\$75', color: Colors.red),
                _PromotionCard(title: 'Enchilada + Refresco', price: '\$120', color: Colors.green),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- LISTVIEW VERTICAL PARA CATEGORÍAS PRINCIPALES ---
          _buildSectionHeader('🍴 Nuestras Categorías'),
          _CategoryListItem(title: '🍳 Desayunos', icon: Icons.breakfast_dining, onTap: () => _navigateToCategory(context, '🍳 Desayunos')),
          _CategoryListItem(title: '🍽️ Comidas', icon: Icons.restaurant, onTap: () => _navigateToCategory(context, '🍽️ Comidas')),
          _CategoryListItem(title: '☕ Cafés', icon: Icons.coffee, onTap: () => _navigateToCategory(context, '☕ Cafés')),
           const SizedBox(height: 20),

          // --- OTRA LISTA PARA OTRAS CATEGORÍAS ---
           _buildSectionHeader(' snacking'),
            _CategoryListItem(title: '🍟 Snacks', icon: Icons.fastfood, onTap: () => _navigateToCategory(context, '🍟 Snacks')),
             _CategoryListItem(title: '🍰 Postres', icon: Icons.cake, onTap: () => _navigateToCategory(context, '🍰 Postres')),
        ],
      ),
    );
  }

  // Helper para navegar a la página de categoría
  void _navigateToCategory(BuildContext context, String categoryTitle) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CategoryPage(categoryTitle: categoryTitle)),
    );
  }

  // Widget para los encabezados de sección
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
    );
  }
}

// --- WIDGETS PERSONALIZADOS PARA EL NUEVO DISEÑO ---

class _PromotionCard extends StatelessWidget {
  final String title; 
  final String price;
  final Color color;
  const _PromotionCard({required this.title, required this.price, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 4,
      margin: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: 180,
        child: Center(
          child: Text('$title\n$price', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

class _CategoryListItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _CategoryListItem({required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 30),
      title: Text(title, style: const TextStyle(fontSize: 18)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: onTap,
    );
  }
}
