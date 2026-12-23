import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nationwide_banking_app_replica/core/constant/images.dart';
import '../../../theme/theme_extension/app_colors.dart';
import 'bottom_sheet_controller.dart';

class BottomBarWidget extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;
  const BottomBarWidget({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final style = Theme.of(context).textTheme;
    final isNavBarVisible = ref.watch(navBarVisibilityProvider);

    return Scaffold(
      backgroundColor: AppColors.bottomNavBarBackground,
      body: navigationShell,
      bottomNavigationBar: AnimatedOpacity(
        opacity: isKeyboardOpen || !isNavBarVisible ? 0.0 : 1.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: AnimatedSlide(
          offset: isKeyboardOpen || !isNavBarVisible ? const Offset(0, 1) : Offset.zero,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: SizedBox(
            height: 80.h,
            width: 300.w,
            child: SizedBox(
              height: 100.h,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (index) {
                  final iconData = [
                    AppImages.logo,
                    navigationShell.currentIndex == 1 ? AppImages.connectionClicked : AppImages.connection,
                    navigationShell.currentIndex == 2 ? AppImages.poundClicked : AppImages.pound,
                    navigationShell.currentIndex == 3 ? AppImages.questionClicked : AppImages.question,
                    navigationShell.currentIndex == 4 ? AppImages.threeDotClicked : AppImages.threeDot,
                  ][index];

                  final labels = ['Home', 'Payments', 'Products', 'Help', 'More'];

                  return GestureDetector(
                    onTap: () => navigationShell.goBranch(index),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          height: 4.h,
                          width: 60.w,
                          decoration: BoxDecoration(
                            color: navigationShell.currentIndex == index ? Colors.red : Colors.transparent,
                            borderRadius: BorderRadius.circular(2.h),
                          ),
                        ),
                        SizedBox(height: 18.h),
                        Image.asset(
                          iconData,
                          width: [30.w, 30.w, 24.w, 30.w, 30.w][index],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          labels[index],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.onPrimary
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            )
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
    );
  }
}