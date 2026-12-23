import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routes/route_name.dart';

class FlexAccount extends StatefulWidget {
  const FlexAccount({
    super.key,
    required this.style,
  });

  final TextTheme style;

  @override
  State<FlexAccount> createState() => _FlexAccountState();
}

class _FlexAccountState extends State<FlexAccount> {
  late TextEditingController amountController;
  late TextEditingController accountController;

  @override
  void initState() {
    amountController = TextEditingController(text: "9324");
    accountController = TextEditingController(text: "1212342423534");
    super.initState();
  }

  @override
  void dispose() {
    amountController.dispose();
    accountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffffffff)),
        color: Color(0xff011547),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.r,
          vertical: 16.r,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('FlexAccount', style: widget.style.titleSmall),
            SizedBox(
              height: 24.h,
              width: 150.w,
                child: TextFormField(
                  style: widget.style.titleSmall,
                  keyboardType: TextInputType.number,
                  controller: amountController,
                  decoration: InputDecoration(
                    prefix: Text("£", style: widget.style.titleSmall,),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    filled: false
                  ),
                  textAlign: TextAlign.start,
                )
            ),
            SizedBox(
              height: 24.h,
              width: 200.w,
                child: TextFormField(
                  style: widget.style.titleSmall,
                  controller: accountController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    filled: false
                  ),
                  textAlign: TextAlign.start,
                )
            ),
          ],
        ),
      ),
    );
  }
}