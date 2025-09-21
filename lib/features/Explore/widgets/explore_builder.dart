import 'package:flutter/material.dart';
import 'package:nectar_application/features/Explore/widgets/product_cart.dart';
import 'package:nectar_application/features/home/models/product_model.dart';

class ExploreBuilder extends StatelessWidget {
  const ExploreBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            mainAxisExtent: 190,
          ),
          itemBuilder: (context, index) {
            return ExploreCart(model: exploreProducts[index]);
          },
          itemCount: exploreProducts.length,
        ),
      ],
    );
  }
}
