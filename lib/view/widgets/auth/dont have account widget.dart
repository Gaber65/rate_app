import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rate_app/core/utils/app_color.dart';
import 'package:rate_app/core/utils/app_string.dart';
import 'package:rate_app/core/utils/constant.dart';
import 'package:rate_app/view/screens/auth/reset_password_screen.dart';

class DontHaveAccountWidget extends StatelessWidget {
  const DontHaveAccountWidget({
    super.key,
    required this.text1,
    required this.text2,
    required this.onPressed,
  });

  final String text1;
  final String text2;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            text1,
            style: Theme.of(context).textTheme.displaySmall!.apply(
              fontSizeFactor: 1.1.sp,
              color: AppColors.dark,
            ),
          ),
          SizedBox(height: 5.h,),
          InkWell(
            onTap: onPressed,
            child: Text(
              text2,
              style: Theme.of(context).textTheme.bodySmall!.apply(
                fontSizeFactor: .9.sp,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ForgetPasswordWidget extends StatelessWidget {
  const ForgetPasswordWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        InkWell(
          onTap: () {
            navigateTo(context, const ResetPasswordScreen());
          },
          child: Text(
            AppString.forgotPassword,
            style: Theme.of(context).textTheme.bodySmall!.apply(
              fontSizeFactor: 1.05.sp,
              color: const Color(0xff1F1D1C),
            ),
          ),
        ),
      ],
    );
  }
}

