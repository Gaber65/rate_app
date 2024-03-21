import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:rate_app/controller/auth_cubit/auth_cubit.dart';
import 'package:rate_app/core/utils/app_color.dart';
import 'package:rate_app/core/utils/app_string.dart';
import 'package:rate_app/core/utils/component_in_general.dart';
import 'package:rate_app/core/utils/constant.dart';
import 'package:rate_app/core/utils/images_paths.dart';
import 'package:rate_app/view/screens/auth/login_screen.dart';
import 'package:rate_app/view/widgets/auth/labelTextWidget.dart';
import 'package:rate_app/view/widgets/auth/login_form.dart';
import 'package:rate_app/view/widgets/auth/sign_up_form.dart';
import 'package:rate_app/view/widgets/auth/validation.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  var formKey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: formKey,
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 100.h,),
                    Text(
                      AppString.resetPasswordDes,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .apply(fontSizeFactor: 1.1.sp ,color: AppColors.dark),
                    ),
                    SizedBox(
                      height: 40.h,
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
                      height: 33.h,
                    ),
                    BlocProvider(
                      create: (context) => AuthCubit(),
                      child: BlocConsumer<AuthCubit, AuthState>(
                        listener: (context,state)
                        {
                          if(state is ForgetPasswordSuccessState)
                          {
                            flutterToast(message: AppString.forgetSuccessfullyMessage , success: true);
                            navigateAndRemove(context, LoginScreen());
                          }
                          if(state is ForgetPasswordErrorState)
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
                                  AuthCubit.get(context).forgetPassword(
                                    email: emailController.text,
                                  );
                                }
                                FocusManager.instance.primaryFocus
                                    ?.unfocus();
                              },
                              child: (state is ForgetPasswordLoadingState)
                                  ? CircularProgressIndicator(
                                color: AppColors.myWhite,)
                                  : Text(AppString.verify,style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .apply(fontSizeFactor: 1.sp, color: AppColors.myWhite),),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

