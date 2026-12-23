import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.style,
    required this.text,
    required this.isSelected,
    required this.onPressed,
  });

  final TextTheme style;
  final String text;
  final bool isSelected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffffffff), width: 2),
          borderRadius: BorderRadius.circular(16.r),
          color: isSelected ? Color(0xffffffff) : Color(0xff00022C),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 4.r),
          child: Text(
            text,
            style: style.bodyMedium?.copyWith(
              color: isSelected ? Color(0xff00022C) : Color(0xffffffff),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
