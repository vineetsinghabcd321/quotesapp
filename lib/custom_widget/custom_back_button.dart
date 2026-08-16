import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quotesapp/core/constants/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  final Color iconColor;
  final double size;
  final VoidCallback? onPressed;
  final IconData icon;

  const CustomBackButton({
    super.key,
    this.iconColor = AppColors.backButtonIcon,
    this.size = 24.0,
    this.onPressed,
    this.icon = Icons.arrow_back_ios_new_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: iconColor, size: size.w),
      splashRadius: (size * 1.2).w,
      onPressed: onPressed ?? () => Get.back(),
      tooltip: 'Back',
    );
  }
}
