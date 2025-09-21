import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nectar_application/core/functions/navigation.dart';
import 'package:nectar_application/core/utils/colors.dart';
import 'package:nectar_application/core/utils/text_styles.dart';
import 'package:nectar_application/features/deatails/pages/product_details.dart';
import 'package:nectar_application/features/home/models/product_model.dart';

class MycartCart extends StatefulWidget {
  const MycartCart({super.key, required this.model});
  final ProductModel model;

  @override
  State<MycartCart> createState() => _MycartCartState();
}

class _MycartCartState extends State<MycartCart> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushTo(context, ProductDetailsScreen(model: widget.model));
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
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
              SizedBox(height: 20),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.model.quantity--;
                      });
                    },
                    child: Container(
                      height: 45,
                      width: 45,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,

                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: AppColors.greyColor),
                      ),
                      child: Icon(Icons.remove, color: AppColors.greyColor),
                    ),
                  ),
                  Gap(10),
                  Text(
                    '${widget.model.quantity}',
                    style: TextStyles.bodyStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkColor,
                    ),
                  ),
                  Gap(10),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.model.quantity++;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: AppColors.greyColor),
                      ),
                      child: Icon(Icons.add, color: AppColors.primaryColor),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Spacer(),
          Column(
            spacing: 30,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(Icons.clear, color: AppColors.greyColor),
              SizedBox(height: 5),
              Text(
                '\$${(widget.model.price * widget.model.quantity).toStringAsFixed(2)}',
                style: TextStyles.bodyStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
