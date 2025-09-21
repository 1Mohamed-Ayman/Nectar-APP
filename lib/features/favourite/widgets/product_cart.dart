import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nectar_application/core/functions/navigation.dart';
import 'package:nectar_application/core/utils/colors.dart';
import 'package:nectar_application/core/utils/text_styles.dart';
import 'package:nectar_application/features/deatails/pages/product_details.dart';
import 'package:nectar_application/features/home/models/product_model.dart';

class FavouriteCart extends StatefulWidget {
  const FavouriteCart({super.key, required this.model});
  final ProductModel model;

  @override
  State<FavouriteCart> createState() => _FavouriteCartState();
}

class _FavouriteCartState extends State<FavouriteCart> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushTo(context, ProductDetailsScreen(model: widget.model));
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Hero(
                tag: widget.model.id,
                child: Image.asset(widget.model.image, width: 100, height: 100),
              ),
            ],
          ),
          Gap(30),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.model.name,
                style: TextStyles.bodyStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 5),
              Text(
                '${widget.model.quantity} kg',
                style: TextStyles.smallStyle(color: AppColors.greyColor),
              ),
            ],
          ),
          Spacer(),
          Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${(widget.model.price * widget.model.quantity).toStringAsFixed(2)}',
                style: TextStyles.bodyStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkColor,
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: AppColors.darkColor),
            ],
          ),
        ],
      ),
    );
  }
}
