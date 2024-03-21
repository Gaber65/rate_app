import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:rate_app/controller/auth_cubit/auth_cubit.dart';
import 'package:rate_app/core/utils/app_color.dart';
import 'package:rate_app/core/utils/app_string.dart';
import 'package:rate_app/core/utils/component_in_general.dart';
import 'package:rate_app/core/utils/constant.dart';
import 'package:rate_app/view/screens/auth/login_screen.dart';
import 'package:rate_app/view/widgets/auth/dont%20have%20account%20widget.dart';
import 'package:rate_app/view/widgets/auth/labelTextWidget.dart';
import 'package:rate_app/view/widgets/auth/validation.dart';

import '../../../core/utils/images_paths.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
    required this.userNameController,
    required this.emailController,
    required this.passwordController,
    required this.formKey,
  });
  final TextEditingController userNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const labelTextAboveTextFormFieldWidget(
          text: AppString.fullName,
        ),
        SizedBox(
          height: 8.h,
        ),
        CustomTextFormField(
          controller: userNameController,
          type: TextInputType.text,
          customPrefix: Padding(
            padding: EdgeInsetsDirectional.only(top: 18.0.h,bottom: 18.h , start: 20.w ,end: 10.h),
            child: SvgPicture.asset(ImagesPath.userIcon , width: 21.w, height: 20.h,),
          ),
          hintText: AppString.fullName,
          obscureText: false,
          iconSize: 18.r,
          validator: (value) {
            String? error =
            userNameValidation(value, context);
            return error;
          },
        ),
        SizedBox(
          height: 16.h,
        ),
        const labelTextAboveTextFormFieldWidget(
          text: AppString.email,
        ),
        SizedBox(
          height: 8.h,
        ),
        CustomTextFormField(
          controller: emailController,
          type: TextInputType.text,
          customPrefix: Padding(
            padding: EdgeInsetsDirectional.only(top: 18.0.h,bottom: 18.h , start: 20.w ,end: 10.h),
            child: SvgPicture.asset(ImagesPath.emailIcon , width: 21.w, height: 20.h,),
          ),
          hintText: AppString.email,
          obscureText: false,
          iconSize: 18.r,
          validator: (value) {
            String? error =
            emailValidation(value, context);
            return error;
          },
        ),
        SizedBox(
          height: 16.h,
        ),
        const labelTextAboveTextFormFieldWidget(
          text: AppString.password,
        ),
        SizedBox(
          height: 8.h,
        ),
        BlocProvider(
          create: (context) => AuthCubit(),
          child: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              var cubit = AuthCubit.get(context);
              return CustomTextFormField(
                controller: passwordController,
                type: TextInputType.text,
                customPrefix: Padding(
                  padding: EdgeInsetsDirectional.only(top: 18.0.h,bottom: 18.h , start: 20.w ,end: 10.h),
                  child: SvgPicture.asset(ImagesPath.lockIcon , width: 21.w, height: 20.h,),
                ),
                hintText: AppString.password,
                customSuffix: InkWell(onTap: (){cubit.changePasswordVisibility();} ,child: Padding(

                  padding:  EdgeInsetsDirectional.only(end: 8.0.h),
                  child: Container(
                      child: Image.asset(cubit.suffix , width: 25.w,height: 25.h,)),
                )),
                obscureText: cubit.isPassword,
                validator: (value) {
                  String? error =
                  passwordValidation(value, context);
                  return error;
                },
              );
            },
          ),
        ),
        SizedBox(
          height: 18.h,
        ),
        SizedBox(
          height: 33.h,
        ),
        BlocProvider(
          create: (context) => AuthCubit(),
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context,state)
            {
              if(state is RegisterSuccessState)
              {
                flutterToast(message: AppString.registerSuccessfullyMessage , success: true);
              }
              if(state is RegisterErrorState)
              {
                flutterToast(message: state.error , success: false);
              }
            },
            builder: (context, state) {
              return SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!
                        .validate()) {
                      AuthCubit.get(context).register(
                        userName: userNameController.text,
                        email: emailController.text,
                        password: passwordController.text,
                      );
                    }
                    FocusManager.instance.primaryFocus
                        ?.unfocus();
                  },
                  child: (state is RegisterLoadingState)
                      ? CircularProgressIndicator(
                    color: AppColors.myWhite,)
                      : Text(AppString.signUp,style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .apply(fontSizeFactor: 1.sp, color: AppColors.myWhite),),
                ),
              );
            },
          ),
        ),
        SizedBox(
          height: 18.h,
        ),
        DontHaveAccountWidget(
          text1: AppString.alreadyHaveAnAccount,
          text2: AppString.signIn,
          onPressed: () {
            navigateTo(context, const LoginScreen());
          },
        ),
      ],
    );
  }
}
