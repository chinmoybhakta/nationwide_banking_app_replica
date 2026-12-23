import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nationwide_banking_app_replica/core/theme/theme_extension/app_colors.dart';
import 'package:nationwide_banking_app_replica/features/screen/transaction_screen/data/model/tile_model.dart';
import 'package:nationwide_banking_app_replica/features/screen/transaction_screen/presentaion/widget/custom_tile.dart';
import 'package:nationwide_banking_app_replica/features/screen/transaction_screen/presentaion/widget/transaction_flex_account.dart';
import 'package:nationwide_banking_app_replica/features/screen/transaction_screen/presentaion/widget/transaction_selection_section.dart';
import '../../../../core/routes/route_name.dart';
class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  late TextEditingController flexAccountController1;
  late TextEditingController yesterdayPriceController;

  @override
  void initState() {
    flexAccountController1 = TextEditingController(text: "07-00-30 - 87654321");
    yesterdayPriceController = TextEditingController(text: "421.18");
    super.initState();
  }

  @override
  void dispose() {
    flexAccountController1.dispose();
    yesterdayPriceController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    final tileList1 = List<Widget>.generate(2, (index){
      return Column(
        children: [
      CustomTile(title: dummyTileData1[index].title,
          price: dummyTileData1[index].price, id: dummyTileData1[index].id,),
      if(index != 1) Padding(
        padding: EdgeInsets.only(left: 60.w),
        child: Divider(),
      )
        ],
      );
    });
    final tileList2 = List<Widget>.generate(10, (index) {
      return Column(
        children: [
          CustomTile(id: dummyTileData2[index].id, title: dummyTileData2[index].title,
              price: dummyTileData2[index].price),
          if(index != 9) Padding(
            padding: EdgeInsets.only(left: 60.w),
            child: Divider(),
          )
        ],
      );
    });
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(18.r),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50.h),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.go(RouteName.homeScreen);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.arrow_back_ios, color: AppColors.secondaryAppColor),
                        Text(
                          'Home',
                          style: style.bodyMedium?.copyWith(
                            color: AppColors.secondaryAppColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(width: 70.w),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'FlexAccount',
                        style: style.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Text(
                      //   '\$3453556',
                      //   style: style.bodyMedium?.copyWith(
                      //     fontWeight: FontWeight.bold,
                      //   ),
                      // ),
                      SizedBox(
                        width: 250.w,
                        child: TextFormField(
                          controller: flexAccountController1,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            filled: false
                          ),
                          textAlign: TextAlign.center,
                          style: style.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              TransactionFlexAccount(style: style),
              SizedBox(height: 20.h),
              TransactionSelectionSection(style: style),
              SizedBox(height: 10.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Transactions", style: style.bodyLarge,),
                  Row(
                    children: [
                      Icon(Icons.search, color: AppColors.secondaryAppColor,),
                      Text("Search & filter", style: style.labelMedium?.copyWith(color: AppColors.secondaryAppColor),)
                    ],
                  )
                ],
              ),
              SizedBox(height: 10.h,),
              Text("Pending"),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.only(top: 16.h, bottom: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.customBox,
                  border: Border.all(
                    color: AppColors.onPrimary
                  ),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                    children: tileList1
                )
              ),
              SizedBox(height: 10.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Yesterday"),
                  //Text("£421.18"),
                  SizedBox(
                    width: 75.w,
                    child: TextFormField(
                      controller: yesterdayPriceController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.end,
                      style: style.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        prefix: Text("£", style: style.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        filled: false
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 8.h),
              Container(
                  padding: EdgeInsets.only(top: 16.h, bottom: 16.h),
                  decoration: BoxDecoration(
                    color: AppColors.customBox,
                    border: Border.all(
                        color: AppColors.onPrimary
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                      children: tileList2
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}