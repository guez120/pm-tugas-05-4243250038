import 'package:flutter/material.dart';
import 'tombol_favorit.dart';

class KartuMenu extends StatelessWidget {
  final String nama;
  final String harga;
  final String kategori;
  final IconData ikon;

  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: tema.colorScheme.secondaryContainer,
          child: Icon(ikon),
        ),
        title: Text(nama),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(harga),
            const SizedBox(height: 4),
            Chip(label: Text(kategori)),
          ],
        ),
        trailing: TombolFavorit(namaMenu: nama),
      ),
    );
  }
}