import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:nectar_application/core/constants/app_images.dart';
import 'package:nectar_application/core/functions/navigation.dart';
import 'package:nectar_application/core/utils/colors.dart';
import 'package:nectar_application/core/utils/text_styles.dart';
import 'package:nectar_application/core/widgets/main_button.dart';
import 'package:nectar_application/features/main/nav_bar_app.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // image
          Image.asset(
            AppImages.welcomePNG,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),

          Positioned(
            bottom: 70,
            left: 30,
            right: 30,
            child: Column(
              children: [
                SvgPicture.asset(AppImages.carrotSVG),
                Gap(30),
                Text(
                  'Welcome\nto our store',
                  textAlign: TextAlign.center,
                  style: TextStyles.titleStyle(
                    color: AppColors.whiteColor,
                    fontSize: 48,
                  ),
                ),
                Text(
                  'Ger your groceries in as fast as one hour',
                  style: TextStyles.bodyStyle(color: AppColors.whiteColor),
                ),
                Gap(40),
                MainButton(
                  width: double.infinity,
                  text: 'Get Started',
                  onPressed: () {
                    pushTo(context, NavBarScreen());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
