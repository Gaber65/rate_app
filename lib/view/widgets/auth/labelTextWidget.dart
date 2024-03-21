import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rate_app/core/utils/app_color.dart';

class labelTextAboveTextFormFieldWidget extends StatelessWidget {
  const labelTextAboveTextFormFieldWidget({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .displaySmall!
          .apply(fontSizeFactor: 1.1.sp, color: AppColors.dark),
    );
  }
}
