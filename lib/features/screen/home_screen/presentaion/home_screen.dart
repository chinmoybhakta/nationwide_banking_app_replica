import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nationwide_banking_app_replica/features/screen/home_screen/presentaion/widgets/flex_account.dart';
import 'package:nationwide_banking_app_replica/features/screen/home_screen/presentaion/widgets/products_flex.dart';

import '../../../../core/routes/route_name.dart';
import '../../../../core/theme/theme_extension/app_colors.dart';
import '../data/provider/toggleProvider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController nameController;

  @override
  void initState() {
    nameController = TextEditingController(text: "John Doe");
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height:40.h),
              Align(
                  alignment: Alignment.bottomRight,
                  child: Icon(Icons.account_circle_outlined,color: AppColors.secondaryAppColor,size: 30,)),
              SizedBox(height: 24.h),
              Text('Home',style: style.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600
              ),),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Text('Good Morning ',style: style.bodyMedium,),
                  SizedBox(
                    width: 100.w,
                    child: TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        filled: false
                      ),
                      textAlign: TextAlign.start,
                      style: style.bodyMedium
                    ),
                  )
                ],
              ),
              SizedBox(height: 12.h),
              Divider(height: 3.h,color: Colors.white.withAlpha(60),),
              SizedBox(height: 18.h),
              Text('Current account',style: style.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),),
              SizedBox(height: 12.h),
              GestureDetector(
                  child: FlexAccount(style: style),
                onTap: (){
                  context.go(RouteName.paymentsScreen);
                },
              ),
              SizedBox(height: 24.h),
              Consumer(
                builder: (_, ref, _) {
                  final showFlex = ref.watch(showFlexProvider);
                  return (showFlex) ? ProductsFlex(style: style) : SizedBox();
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}
