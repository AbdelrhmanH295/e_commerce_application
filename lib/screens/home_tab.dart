import 'package:e_commerce_application/custom_widgets/custom_text_field.dart';
import 'package:e_commerce_application/model/categories_model.dart';
import 'package:e_commerce_application/utils/app_assets.dart';
import 'package:e_commerce_application/utils/app_colors.dart';
import 'package:e_commerce_application/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class HomeTab extends StatelessWidget {
  HomeTab({super.key});
  List<CategoriesModel> categorie = [
    CategoriesModel(title: "Women's fashion", image: AppAssets.women_Fashion),
    CategoriesModel(title: "Men's fashion", image: AppAssets.man_Fashion),
    CategoriesModel(
        title: "Laptops & Electronics", image: AppAssets.laptops_Electronics),
    CategoriesModel(title: "Baby Toys", image: AppAssets.baby_category),
    CategoriesModel(title: "Beauty", image: AppAssets.beauty_categorie),
    CategoriesModel(title: "Headphones", image: AppAssets.headphone_categorie),
    CategoriesModel(title: "Skincare", image: AppAssets.skin_care_categorie),
    CategoriesModel(title: "Camera", image: AppAssets.camera_categorie),
  ];
  List<String> homeAppliance = [
    AppAssets.washing_machine,
    AppAssets.new_cooker,
    AppAssets.steam_iron
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        body: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Row(
              children: [
                SizedBox(
                  width: width * 0.8,
                  child: CustomTextFormField(
                    hintText: 'what do you search for?',
                    hintStyle: AppStyles.regular14Blue,
                    prefixIcon: Icon(
                      Icons.search,
                      size: 32,
                      color: AppColors.blueColor,
                    ),
                    colorBorderSide: AppColors.blueColor,
                    borderRadius: 25,
                  ),
                ),
                SizedBox(
                  width: width * 0.025,
                ),
                Icon(
                  Icons.shopping_cart_outlined,
                  size: 36,
                  color: AppColors.blueColor,
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.02,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AppAssets.sale_photo),
                SizedBox(
                  height: height * 0.02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Categories',
                      style: AppStyles.regular14Blue
                          .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'View a ll',
                      style: AppStyles.regular14Blue
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                SizedBox(
                  height: 300,
                  child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 2,
                      crossAxisSpacing: 4,
                      childAspectRatio: 1.5,
                    ),
                    itemCount: categorie.length,
                    itemBuilder: (BuildContext context, int index) {
                      final category = categorie[index];
                      return Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage(category.image),
                          ),
                          SizedBox(height: height * 0.01),
                          Text(category.title, textAlign: TextAlign.center),
                        ],
                      );
                    },
                  ),
                ),
                Text(
                  'Home Appliance',
                  style: AppStyles.regular14Blue
                      .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: height * 0.01),
                SizedBox(
                  height: 150,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: width*0.06,),
                    scrollDirection: Axis.horizontal,
                    
                    itemCount: homeAppliance.length,
                    itemBuilder: (BuildContext context, int index) {
                      final homeAppliancephoto = homeAppliance[index];
                      return Image.asset(homeAppliance[index],fit: BoxFit.cover,);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
