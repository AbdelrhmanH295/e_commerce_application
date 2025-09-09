import 'package:e_commerce_application/custom_widgets/custom_text_field.dart';
import 'package:e_commerce_application/utils/app_colors.dart';
import 'package:e_commerce_application/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CategoriesTab extends StatelessWidget {
  const CategoriesTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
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
      ],
    );
  }
}
