import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nationwide_banking_app_replica/core/constant/images.dart';
import '../../../../core/routes/route_name.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    moveToNextScreen();
  }

  Future<void> moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 1));
    if (mounted) {
      context.pushReplacement(RouteName.homeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: const Color(0xff011546),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(AppImages.logo, width: 50.w, height: 50.h),
                  SizedBox(width: 5.h),
                  Text('nationwide', style: style.headlineLarge?.copyWith(
                    fontSize: 48.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  )),
                ],
              ),
            ),
            Positioned(
              bottom: 35.h,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 4,
                  ),
                  SizedBox(height: 18.h),
                  Text(
                    'Establishing secure connection',
                    style: style.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
