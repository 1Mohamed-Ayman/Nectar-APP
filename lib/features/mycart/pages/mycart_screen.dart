import 'package:flutter/material.dart';

import 'package:nectar_application/features/mycart/widgets/mycart_builder.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Cart'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            Column(
              children: [Divider(), SizedBox(height: 10), MyCartBuilder()],
            ),
          ],
        ),
      ),
    );
  }
}
