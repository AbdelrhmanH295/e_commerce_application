import 'dart:math';

import 'package:e_commerce_application/custom_widgets/custom_text_field.dart';
import 'package:e_commerce_application/screens/account_tab.dart';
import 'package:e_commerce_application/screens/categories_tab.dart';
import 'package:e_commerce_application/screens/home_tab.dart';
import 'package:e_commerce_application/screens/wishlist_tab.dart';
import 'package:e_commerce_application/utils/app_assets.dart';
import 'package:e_commerce_application/utils/app_colors.dart';
import 'package:e_commerce_application/utils/app_routes.dart';
import 'package:e_commerce_application/utils/app_styles.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabs = [HomeTab(), CategoriesTab(), WishlistTab(), AccountTab()];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset(AppAssets.appBarLeading),
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: tabs,
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: NavigationBar(
            animationDuration: Durations.medium4,
            height: 60,
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            indicatorShape: CircleBorder(
              eccentricity: 0.2,
            ),
            indicatorColor: AppColors.whiteColor,
            backgroundColor: AppColors.blueColor,
            destinations: [
              NavigationDestination(
                  selectedIcon: Image.asset(
                    AppAssets.home_tab,
                    color: AppColors.blueColor,
                  ),
                  icon: Image.asset(
                    AppAssets.home_tab,
                    color: AppColors.whiteColor,
                  ),
                  label: 'Home'),
              NavigationDestination(
                  selectedIcon: Image.asset(
                    AppAssets.bottomNavigationBar_icon2,
                    color: AppColors.blueColor,
                  ),
                  icon: Image.asset(AppAssets.bottomNavigationBar_icon2,
                      color: AppColors.whiteColor),
                  label: 'categories'),
              NavigationDestination(
                  selectedIcon: Image.asset(
                    AppAssets.favorite_tab,
                    color: AppColors.blueColor,
                  ),
                  icon: Image.asset(AppAssets.favorite_tab,
                      color: AppColors.whiteColor),
                  label: 'wishlist'),
              NavigationDestination(
                  selectedIcon: Image.asset(
                    AppAssets.user_tab,
                    color: AppColors.blueColor,
                  ),
                  icon: Image.asset(AppAssets.user_tab,
                      color: AppColors.whiteColor),
                  label: 'Account'),
            ]),
      ),
    );
  }
}
/*
  // ClipRRect(
          //   borderRadius: BorderRadius.circular(12),
          //   child: BottomNavigationBar(
          //       type: BottomNavigationBarType.fixed,
          //       elevation: 0,
          //       currentIndex: 0,
          //       selectedItemColor: AppColors.redColor,
          //       backgroundColor: AppColors.blueColor,
          //       items: [
          //         BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          //         BottomNavigationBarItem(
          //             icon: Image.asset(AppAssets.bottomNavigationBar_icon2),
          //             label: ''),
          //         BottomNavigationBarItem(
          //             icon: Image.asset(AppAssets.favorite_tab), label: ''),
          //         BottomNavigationBarItem(
          //             icon: Image.asset(AppAssets.user_tab), label: ''),
          //       ]),
          // )*/