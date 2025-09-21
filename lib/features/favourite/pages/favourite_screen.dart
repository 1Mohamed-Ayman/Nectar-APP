import 'package:flutter/material.dart';
import 'package:nectar_application/features/favourite/widgets/mycart_builder.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favourite'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            Column(children: [Divider(), FavouriteBuilder()]),
          ],
        ),
      ),
    );
  }
}
