import 'package:flutter/material.dart';
import 'widgets/kartu_menu.dart';

void main() => runApp(const MenuUmkmApp());

class MenuUmkmApp extends StatelessWidget {
  const MenuUmkmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warung Guez - Medan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HalamanMenu(),
    );
  }
}

class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final skema = tema.colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Warung Guez - Medan')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Keranjang masih kosong')),
          );
        },
        child: const Icon(Icons.shopping_cart),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Warung Guez',
            textAlign: TextAlign.center,
            style: tema.textTheme.headlineSmall,
          ),
          Text(
            'Kuliner Khas Medan • Halal • Buka 10.00 - 22.00',
            textAlign: TextAlign.center,
            style: tema.textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton(
                onPressed: () {},
                child: const Text('Pesan'),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {},
                child: const Text('Lihat Menu'),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {},
                child: const Text('Bagikan'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: skema.surfaceContainerHighest,
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text('Jl. Willem Iskandar, Medan'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('0821-0000-4243'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.access_time),
                  title: Text('Buka 10.00 - 22.00 WIB'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Menu Favorit', style: tema.textTheme.titleLarge),
          const SizedBox(height: 8),
          const KartuMenu(
            nama: 'Nasi Goreng Medan',
            harga: 'Rp18.000',
            kategori: 'Makanan',
            ikon: Icons.rice_bowl,
          ),
          const KartuMenu(
            nama: 'Mie Aceh Guez',
            harga: 'Rp20.000',
            kategori: 'Makanan',
            ikon: Icons.ramen_dining,
          ),
          const KartuMenu(
            nama: 'Soto Medan',
            harga: 'Rp17.000',
            kategori: 'Makanan',
            ikon: Icons.soup_kitchen,
          ),
          const KartuMenu(
            nama: 'Es Teh Manis',
            harga: 'Rp7.000',
            kategori: 'Minuman',
            ikon: Icons.local_drink,
          ),
        ],
      ),
    );
  }
}