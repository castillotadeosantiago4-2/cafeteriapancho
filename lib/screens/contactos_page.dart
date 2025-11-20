import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactosPage extends StatelessWidget {
  const ContactosPage({super.key});

  // Función para lanzar URLs. Recibe un String y lo convierte a Uri.
  void _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      // En un caso real, aquí podrías mostrar un error al usuario.
      print('No se pudo lanzar $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contactos'),
      ),
      body: ListView(
        children: [
          // Ya no se usa 'const' en la lista para poder añadir onTap.
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Teléfono'),
            subtitle: const Text('+1 234 567 890'),
            onTap: () => _launchURL('tel:+1234567890'), // Llama al teléfono.
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Correo electrónico'),
            subtitle: const Text('contacto@cafeteriapancho.com'),
            onTap: () => _launchURL('mailto:contacto@cafeteriapancho.com'), // Abre el email.
          ),
          const ListTile(
            // Este ListTile no es interactivo por ahora.
            leading: Icon(Icons.location_on),
            title: Text('Dirección'),
            subtitle: Text('Calle Falsa 123, Ciudad, País'),
          ),
          ListTile(
            leading: const Icon(Icons.public),
            title: const Text('Sitio Web'),
            subtitle: const Text('www.cafeteriapancho.com'),
            onTap: () => _launchURL('https://www.cafeteriapancho.com'), // Abre la web.
          ),
        ],
      ),
    );
  }
}
