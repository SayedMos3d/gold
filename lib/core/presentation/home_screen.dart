import 'package:flutter/material.dart';
import 'package:gold/core/constants/app_strings.dart';
import 'package:gold/core/constants/colors.dart';
import 'package:gold/core/widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CustomButton(
              width: MediaQuery.of (context).size.width * 0.5,
              height: 50,
              color: AppColors.goldColor,
              text: AppStrings.gold,
              textColor: Colors.black,
            ),

          ),
            SizedBox(height: 35
              ,),
          Center(
            child: CustomButton(
              width: MediaQuery.of (context).size.width * 0.5,
              height: 50,
              color: AppColors.sliverColor,
              text:AppStrings.sliver,
              textColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
