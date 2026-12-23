import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nationwide_banking_app_replica/features/screen/home_screen/data/provider/toggleProvider.dart';

import 'custom_button.dart';

class ProductsFlex extends ConsumerWidget {
  const ProductsFlex({super.key, required this.style});

  final TextTheme style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showFlex = ref.watch(showFlexProvider);
    final buttonState = ref.watch(toggleButtonProvider);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffffffff)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 8.r),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Products you might like',
                    style: style.bodyLarge?.copyWith(
                      color: Color(0xffffffff),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    ref.read(showFlexProvider.notifier).state = false;
                  },
                  icon: Icon(
                    Icons.close,
                    color: Color(0xffffffff).withAlpha(90),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                CustomButton(
                  style: style,
                  text: 'FlexPlus',
                  isSelected: buttonState == 1 ? true : false,
                  onPressed: () =>
                      ref.read(toggleButtonProvider.notifier).state = 1,
                ),
                SizedBox(width: 8.w),
                CustomButton(
                  style: style,
                  text: 'Mortgage',
                  isSelected: buttonState == 2 ? true : false,
                  onPressed: () =>
                      ref.read(toggleButtonProvider.notifier).state = 2,
                ),
              ],
            ),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
