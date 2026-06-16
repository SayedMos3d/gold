import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/colors.dart';
import '../cubit/gold_cubit.dart';
import '../cubit/gold_state.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          'Gold',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.goldColor,
          ),
        ),
      ),
      body: BlocBuilder<GoldCubit, GoldState>(
        builder: (context, state) {
          if (state is GoldLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is GoldSuccess) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/gold.png'),

                  const SizedBox(height: 20),

                  Text(
                    '${state.goldModel.price} USD',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.goldColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    state.goldModel.updatedAtReadable,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is GoldError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(
                  color: Colors.red,
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}