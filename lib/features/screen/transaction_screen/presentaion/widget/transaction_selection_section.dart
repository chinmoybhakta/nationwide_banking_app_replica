import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nationwide_banking_app_replica/core/constant/images.dart';

import '../../../../../core/routes/route_name.dart';

class TransactionSelectionSection extends StatelessWidget {
  const TransactionSelectionSection({
    super.key,
    required this.style,
  });

  final TextTheme style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.r,
        vertical: 16.r,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Image.asset(AppImages.connectionTr, width: 30.w,)
              ),
              SizedBox(height: 5.h),
              Text("Pay or move money", style: style.labelSmall,)
            ],
          ),
          Column(
            children: [
              Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Image.asset(AppImages.card, width: 30.w,)
              ),
              SizedBox(height: 5.h),
              Text("Manage Cards", style: style.labelSmall,)
            ],
          ),
          Column(
            children: [
              Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Image.asset(AppImages.threeDotTr, width: 30.w,)
              ),
              SizedBox(height: 5.h),
              Text("More options", style: style.labelSmall,)
            ],
          ),
        ],
      ),
    );
  }
}