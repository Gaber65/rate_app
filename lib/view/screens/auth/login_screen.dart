import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rate_app/core/utils/app_color.dart';
import 'package:rate_app/core/utils/app_string.dart';
import 'package:rate_app/view/widgets/auth/login_form.dart';
import 'package:rate_app/view/widgets/auth/sign_up_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
                      AppString.signInDes,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .apply(fontSizeFactor: 1.1.sp ,color: AppColors.dark),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    LoginForm(emailController: emailController, passwordController: passwordController, formKey: formKey),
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

