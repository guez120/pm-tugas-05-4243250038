import 'package:flutter/material.dart';

class TombolFavorit extends StatefulWidget {
  final String namaMenu;
  const TombolFavorit({super.key, required this.namaMenu});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_favorit ? Icons.favorite : Icons.favorite_border),
      color: Theme.of(context).colorScheme.primary,
      onPressed: () {
        setState(() => _favorit = !_favorit);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _favorit
                  ? '${widget.namaMenu} ditambah ke favorit'
                  : '${widget.namaMenu} dihapus dari favorit',
            ),
          ),
        );
      },
    );
  }
}