import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_color.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatelessWidget {
  final IconData? suffix;
  final Widget? customSuffix;
  final Widget? customPrefix;
  final IconData? prefix;
  final TextEditingController? controller;
  final bool obscureText;
  final String? hintText;
  final String? Function(String? val)? validator;
  dynamic onTap;
  dynamic suffixPressed;
  dynamic prefixPressed;
  final double width;
  final TextInputType type;
  double? iconSize = 20.r;
  double? borderRadius;
  final onChanged;
  Color? borderColor;
  Color? hintTextColor;
  Color? fillColor;
  double? borderWidth;
  bool? readOnly = false;
  int? maxLines;
  List<TextInputFormatter>? inputFormatters = [];



  CustomTextFormField({
    Key? key,
     this.controller,
    required this.obscureText,
    this.suffixPressed,
    this.hintText,
    this.suffix,
     this.validator,
    required this.type,
    this.onTap,
    this.width = double.infinity,
    this.prefixPressed,
    this.prefix,
    this.iconSize,
    this.inputFormatters,
    this.onChanged,
    this.readOnly = false,
    this.customSuffix,
    this.customPrefix,
    this.borderColor = const Color(0xffE1E1E1),
    this.hintTextColor = const Color(0xff947F9A),
    this.fillColor = const Color(0xffFDFDFD),
    this.borderRadius = 18,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      obscureText: obscureText,
      onChanged: onChanged,
      inputFormatters: inputFormatters,
      readOnly: readOnly!,
maxLines: maxLines,
      style: Theme.of(context).textTheme.displaySmall!.apply(
        fontSizeFactor: 1.1.sp,
        color: AppColors.dark,
      ),
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: fillColor,
        errorMaxLines: 2,
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius!).r,
            borderSide: BorderSide(
              color: AppColors.myRed,
            )
        ),
        hintStyle: Theme.of(context).textTheme.displaySmall!.apply(fontSizeFactor: 1.1.sp , color: hintTextColor),
        errorBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius!).r,
            borderSide: BorderSide(
              color: AppColors.myRed,
            )
        ),
        focusedBorder:  OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius!).r,
          borderSide: BorderSide(
            color:borderColor!,
            strokeAlign: 1

          ),

        ),

        errorStyle: Theme.of(context).textTheme.displaySmall!.apply(fontSizeFactor: 1.sp, color: AppColors.myRed),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius!).r,
          borderSide: BorderSide(
            color: borderColor!,
            width: .5,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 3.h , horizontal: 16.w),
        prefixIcon:(customPrefix != null)? customPrefix : prefix != null? Icon(prefix , color: AppColors.myGrey,  size: iconSize,) :null,
        suffixIcon: (customSuffix != null)? customSuffix :suffix != null
            ? IconButton(onPressed: suffixPressed, icon: Icon(suffix , color: AppColors.myGrey, size: iconSize,))
            : null,
      ),
    );
  }
}












