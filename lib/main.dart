import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gold/core/presentation/home_screen.dart';
import 'package:gold/core/routing/routes.dart';

import 'features/gold/data/repo/gold_repo.dart';
import 'features/gold/presentation/cubit/gold_cubit.dart';
import 'features/gold/presentation/screens/gold_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routes: {
        AppRoutes.homeScreen: (_) => const HomeScreen(),

        AppRoutes.goldScreen: (_) => BlocProvider(
          create: (_) => GoldCubit(
            GoldRepo(),
          )..getGoldPrice(),
          child: const GoldScreen(),
        ),
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      initialRoute: AppRoutes.homeScreen,
    );
  }
}