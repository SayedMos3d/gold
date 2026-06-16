import 'package:flutter/material.dart';
import 'package:gold/core/constants/app_strings.dart';
import 'package:gold/core/constants/colors.dart';
import 'package:gold/core/widgets/custom_button.dart';
import '../routing/routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              width: MediaQuery.of(context).size.width * 0.5,
              height: 50,
              color: AppColors.goldColor,
              text: AppStrings.gold,
              textColor: Colors.black,
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.goldScreen,
                );
              },
            ),

            const SizedBox(height: 35),

            CustomButton(
              width: MediaQuery.of(context).size.width * 0.5,
              height: 50,
              color: AppColors.sliverColor,
              text: AppStrings.sliver,
              textColor: Colors.black,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}