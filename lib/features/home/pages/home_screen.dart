import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nectar_application/core/utils/colors.dart';
import 'package:nectar_application/core/widgets/custom_text_field.dart';
import 'package:nectar_application/features/home/widgets/best_selling_builder.dart';
import 'package:nectar_application/features/home/widgets/exclusive_offer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SvgPicture.asset(
          'assets/images/welcome.svg',
          height: 50,
          colorFilter: const ColorFilter.mode(
            AppColors.primaryColor,
            BlendMode.srcIn,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            Column(
              children: [
                CustomTextField(
                  hint: 'Search store',
                  prefix: Icon(Icons.search),
                ),
              ],
            ),
            SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ExclusiveOfferBuilder(),
                    SizedBox(height: 20),
                    BestSellingBuilder(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
