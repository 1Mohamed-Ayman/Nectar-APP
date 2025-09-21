import 'package:flutter/material.dart';
import 'package:nectar_application/core/widgets/main_button.dart';
import 'package:nectar_application/features/favourite/widgets/product_cart.dart';

import 'package:nectar_application/features/home/models/product_model.dart';

class FavouriteBuilder extends StatelessWidget {
  const FavouriteBuilder({super.key});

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
            mainAxisExtent: 116,
          ),
          itemBuilder: (context, index) {
            // Add a divider below each item except the last one
            return Column(
              children: [
                FavouriteCart(model: sodaProducts[index]),
                if (index < sodaProducts.length - 1) const Divider(),
              ],
            );
          },
          itemCount: sodaProducts.length,
        ),
        SizedBox(height: 260),
        MainButton(text: 'Go to Checkout', onPressed: () {}),
      ],
    );
  }
}
