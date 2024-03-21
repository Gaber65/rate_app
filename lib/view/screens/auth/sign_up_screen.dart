import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rate_app/core/utils/app_color.dart';
import 'package:rate_app/core/utils/app_string.dart';
import 'package:rate_app/view/widgets/auth/sign_up_form.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  var formKey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var userNameController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    userNameController.dispose();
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
                    SizedBox(height: 50.h,),
                    Text(
                      AppString.signUp,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .apply(fontSizeFactor: 1.1.sp ,color: AppColors.dark),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    SignUpForm(userNameController: userNameController, emailController: emailController, passwordController: passwordController, formKey: formKey),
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

