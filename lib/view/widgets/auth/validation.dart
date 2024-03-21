
import 'package:flutter/cupertino.dart';
import 'package:rate_app/core/utils/app_string.dart';

String? passwordValidation(String? va ,  BuildContext context) {
  if (va!.isEmpty) {
    return AppString.fieldIsRequired;
  }
 if (va!.length < 8) {
    return AppString.passwordIsShort;
  }
  return null;
}

String? emailValidation(va, BuildContext context) {
  if (va!.isEmpty) {
    return AppString.fieldIsRequired;
  }
  final bool emailValid = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(va);
  if (emailValid != true) {
    return AppString.emailIsShort;
  }
  return null;
}

String? userNameValidation(va , BuildContext context) {
  if (va!.isEmpty) {
    return AppString.fieldIsRequired;
  }
  if (va!.length < 3) {
    return AppString.nameIsShort;
  }
  return null;
}