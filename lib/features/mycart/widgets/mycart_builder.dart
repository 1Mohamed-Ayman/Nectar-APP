import 'package:flutter/material.dart';
import 'package:nectar_application/core/widgets/main_button.dart';

import 'package:nectar_application/features/home/models/product_model.dart';
import 'package:nectar_application/features/mycart/widgets/product_cart.dart';

class MyCartBuilder extends StatelessWidget {
  const MyCartBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            mainAxisExtent: 150,
          ),
          itemBuilder: (context, index) {
            // Add a divider below each item except the last one
            return Column(
              spacing: 15,
              children: [
                MycartCart(model: sodaProducts[index]),
                if (index < sodaProducts.length - 1) const Divider(),
              ],
            );
          },
          itemCount: sodaProducts.length,
        ),
        SizedBox(height: 140),
        MainButton(text: 'Go to Checkout', onPressed: () {}),
      ],
    );
  }
}
