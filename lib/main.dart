import 'package:e_commerce_application/screens/account_tab.dart';
import 'package:e_commerce_application/screens/categories_tab.dart';
import 'package:e_commerce_application/screens/home_screen.dart';
import 'package:e_commerce_application/screens/home_tab.dart';
import 'package:e_commerce_application/screens/wishlist_tab.dart';
import 'package:e_commerce_application/utils/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.homeScreen,
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.homeScreen: (context) => HomeScreen(),
        AppRoutes.homeScreenTab: (context) => HomeTab(),
        AppRoutes.categoriesScreenTab: (context) => CategoriesTab(),
        AppRoutes.wishlistScreenTab: (context) => WishlistTab(),
        AppRoutes.accountScreenTab: (context) => AccountTab(),
      },
    );
  }
}
