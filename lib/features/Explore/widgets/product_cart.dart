import 'package:flutter/material.dart';
import 'package:nectar_application/core/functions/navigation.dart';
import 'package:nectar_application/core/utils/colors.dart';
import 'package:nectar_application/core/utils/text_styles.dart';
import 'package:nectar_application/features/deatails/pages/product_details.dart';
import 'package:nectar_application/features/home/models/product_model.dart';

class ExploreCart extends StatefulWidget {
  const ExploreCart({super.key, required this.model});
  final ProductModel model;

  @override
  State<ExploreCart> createState() => _ExploreCartState();
}

class _ExploreCartState extends State<ExploreCart> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushTo(context, ProductDetailsScreen(model: widget.model));
      },
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: widget.model.color,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Hero(
                    tag: widget.model.id,
                    child: Image.asset(
                      widget.model.image,
                      width: 120,
                      height: 120,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Column(
              children: [
                Text(
                  widget.model.name,
                  style: TextStyles.bodyStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
