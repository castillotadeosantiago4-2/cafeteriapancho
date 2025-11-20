import 'package:cafeteriapancho/providers/auth_provider.dart';
import 'package:cafeteriapancho/providers/cart_provider.dart';
import 'package:cafeteriapancho/providers/order_provider.dart';
import 'package:cafeteriapancho/providers/theme_provider.dart';
import 'package:cafeteriapancho/providers/user_provider.dart';
import 'package:cafeteriapancho/screens/add_address_page.dart';
import 'package:cafeteriapancho/screens/add_payment_method_page.dart'; // Importación añadida
import 'package:cafeteriapancho/screens/addresses_page.dart';
import 'package:cafeteriapancho/screens/cart_page.dart';
import 'package:cafeteriapancho/screens/orders_page.dart';
import 'package:cafeteriapancho/screens/payment_methods_page.dart';
import 'package:cafeteriapancho/screens/perfil_page.dart';
import 'package:cafeteriapancho/screens/registro_usuario.dart';
import 'package:flutter/material.dart';
import 'package:cafeteriapancho/screens/configura_page.dart';
import 'package:cafeteriapancho/screens/home_page.dart';
import 'package:cafeteriapancho/screens/inicio_page.dart';
import 'package:cafeteriapancho/screens/contactos_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => OrderProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: "Cafetería Pancho",
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: themeProvider.themeMode,
            debugShowCheckedModeBanner: false,
            initialRoute: '/',
            routes: {
              '/': (context) => const HomePage(),
              '/inicio': (context) => const InicioPage(),
              '/configuracion': (context) => const ConfiguraPage(),
              '/contactos': (context) => const ContactosPage(),
              '/perfil': (context) => const PerfilPage(),
              '/cart': (context) => const CartPage(),
              '/registro': (context) => const RegistroUsuarioPage(),
              '/orders': (context) => const OrdersPage(),
              '/addresses': (context) => const AddressesPage(),
              '/add-address': (context) => const AddAddressPage(),
              '/payment-methods': (context) => const PaymentMethodsPage(),
              '/add-payment-method': (context) => const AddPaymentMethodPage(), // Ruta añadida
            },
          );
        },
      ),
    );
  }
}
