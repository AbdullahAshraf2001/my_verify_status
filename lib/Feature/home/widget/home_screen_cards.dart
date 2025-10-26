import 'package:flutter/material.dart';
import 'package:my_verify_status/core/utilities/app_colors.dart';

class HomeScreenCards extends StatelessWidget {
  final String title;
  final IconData image;
  final dynamic onTap;

  const HomeScreenCards({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColors.backGroundCardIconColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              image,
              size: MediaQuery.of(context).size.height * 0.1,
              color: AppColors.cardIconColor,
            ),
            SizedBox(height: 12,),
            Text(title,style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textColor,
            ),),
          ],
        ),
      ),
    );
  }
}
