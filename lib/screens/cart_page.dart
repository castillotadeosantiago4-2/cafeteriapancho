import 'package:cafeteriapancho/models/product.dart';
import 'package:cafeteriapancho/providers/cart_provider.dart';
import 'package:cafeteriapancho/providers/order_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- PÁGINA DEL CARRITO RECONSTRUIDA PARA SER SIMPLE Y ROBUSTA ---
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Carrito'),
      ),
      body: cart.items.isEmpty
          ? const Center(
              child: Text('Tu carrito está vacío.', style: TextStyle(fontSize: 18, color: Colors.grey)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (ctx, i) {
                      final product = cart.items[i];
                      return ListTile(
                        title: Text(product.name),
                        subtitle: Text('\$${product.price.toStringAsFixed(2)} MXN'),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                          onPressed: () {
                            cart.remove(product);
                          },
                        ),
                      );
                    },
                  ),
                ),
                _buildTotalCard(context, cart), // Widget para el total
              ],
            ),
    );
  }

  Widget _buildTotalCard(BuildContext context, CartProvider cart) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const Text('Total:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Chip(
                  label: Text(
                    '\$${cart.totalPrice.toStringAsFixed(2)} MXN',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text('Confirmar Pedido', style: TextStyle(fontSize: 18)),
                onPressed: () {
                  // Llama al provider de pedidos y luego limpia el carrito.
                  Provider.of<OrderProvider>(context, listen: false).addOrder(cart.items, cart.totalPrice);
                  cart.clear();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('¡Pedido realizado con éxito!')),
                  );
                  // Vuelve a la página principal.
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
