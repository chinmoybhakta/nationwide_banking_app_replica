import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/theme_extension/app_colors.dart';
import '../../data/provider/customBoxFirstLetterProvider.dart';

class CustomTile extends ConsumerStatefulWidget {
  final int id;
  final String title;
  final double price;
  const CustomTile({
    super.key,
    required this.id,
    required this.title,
    required this.price,
  });

  @override
  ConsumerState<CustomTile> createState() => _CustomTileState();
}

class _CustomTileState extends ConsumerState<CustomTile> {
  late TextEditingController titleController;
  late TextEditingController priceController;

  @override
  initState(){
    titleController = TextEditingController(text: widget.title);
    priceController = TextEditingController(text: widget.price.toString());
    super.initState();
  }

  @override
  void didUpdateWidget(CustomTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.title != oldWidget.title) {
      titleController.text = widget.title;
    }
    if (widget.price != oldWidget.price) {
      priceController.text = widget.price.toString();
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    final firstLetter = ref.watch(firstLetterProvider(widget.id)) == "" ? widget.title[0] : ref.watch(firstLetterProvider(widget.id));
    return ListTile(
      leading: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.onPrimary,
            width: 2.w,
          ),
          borderRadius: BorderRadius.circular(4.r),
          color: AppColors.textContainerColor
        ),
        child: Padding(
          padding: EdgeInsets.all(8.r),
            child: Center(child: Text(firstLetter, style: style.bodyMedium?.copyWith(color: AppColors.secondaryAppColor))),
        ),
      ),
      // title: Text(widget.title, style: style.bodyMedium?.copyWith(color: AppColors.onPrimary),),
      title: TextFormField(
        onChanged: (value)=>ref.read(firstLetterProvider(widget.id).notifier).state = value[0],
        textAlign: TextAlign.start,
        style: style.bodyMedium?.copyWith(color: AppColors.onPrimary),
        controller: titleController,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.zero,
          filled: false,
          border: InputBorder.none,
          //hintStyle: style.bodyMedium?.copyWith(color: AppColors.onPrimary),
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Text("-£${widget.price}", style: style.bodyMedium?.copyWith(color: AppColors.onPrimary)),
          SizedBox(
            width: 70.w,
            child: TextFormField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.end,
              style: style.bodyMedium?.copyWith(color: AppColors.onPrimary),
              controller: priceController,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                filled: false,
                prefix: Text("-£", style: style.bodyMedium?.copyWith(color: AppColors.onPrimary)),
                border: InputBorder.none,
                //hintStyle: style.bodyMedium?.copyWith(color: AppColors.onPrimary),
              )
            ),
          ),
          SizedBox(width: 5.w),
          Icon(Icons.arrow_forward_ios_outlined, color: AppColors.secondaryAppColor,)
        ],
      ),
    );
  }
}
