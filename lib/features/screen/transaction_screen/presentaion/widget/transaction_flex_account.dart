import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nationwide_banking_app_replica/core/theme/theme_extension/app_colors.dart';

import '../../../../../core/routes/route_name.dart';

class TransactionFlexAccount extends StatefulWidget {
  const TransactionFlexAccount({
    super.key,
    required this.style,
  });

  final TextTheme style;

  @override
  State<TransactionFlexAccount> createState() => _TransactionFlexAccountState();
}

class _TransactionFlexAccountState extends State<TransactionFlexAccount> {
  late TextEditingController flexAccountController2;

  @override
  void initState() {
    flexAccountController2 = TextEditingController(text: "9324");
    super.initState();
  }

  @override
  void dispose() {
    flexAccountController2.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=> context.push(RouteName.transactionScreen),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.onPrimary),
          color: AppColors.customBox,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.r,
            vertical: 16.r,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FlexAccount', style: widget.style.titleSmall),
                  SizedBox(
                    width: 200.w,
                      // child: Text('\$9324', style: widget.style.titleSmall)
                    child: TextFormField(
                      controller: flexAccountController2,
                      decoration: InputDecoration(
                        prefix: Text("£", style: widget.style.titleLarge,),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        filled: false
                      ),
                      textAlign: TextAlign.start,
                      style: widget.style.titleLarge,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  Text('Available', style: widget.style.titleSmall),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.info_outline),
                  Text('More Info', style: widget.style.titleSmall),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}