import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:rate_app/core/utils/constant.dart';
import 'package:rate_app/core/utils/images_paths.dart';
import 'package:rate_app/model/user_model.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  static AuthCubit get(context) => BlocProvider.of(context);

  String suffix = ImagesPath.eyeSlash;
  bool isPassword = true;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? ImagesPath.eyeSlash : ImagesPath.eyeOpenIcon;
    emit(ChangePasswordState());
  }

  Future login({
    required String email,
    required String password,
  }) async {
    try {
      emit(LoginLoadingState());
      final response = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print(response);
      token = FirebaseAuth.instance.currentUser!.uid;
      print(token);
      emit(LoginSuccessState());
    } catch (e) {
      emit(LoginErrorState(e.toString()));
      rethrow;
    }
  }

  Future register({
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      emit(RegisterLoadingState());
      final response = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      ).then((value) async
      {
        await FirebaseFirestore.instance.collection('users').doc(FirebaseAuth.instance.currentUser!.uid).set(
            {
              'email':email,
              'name':userName,
              'uId': FirebaseAuth.instance.currentUser!.uid,

            });
        token = FirebaseAuth.instance.currentUser!.uid;
        print(token);
        emit(RegisterSuccessState());
      });
  print(response);
    } catch (e) {
      emit(RegisterErrorState(e.toString()));
      rethrow;
    }
  }



  Future forgetPassword({
    required String email,
  }) async {
    try {
      emit(ForgetPasswordLoadingState());
      final response = await FirebaseAuth.instance
          .sendPasswordResetEmail(
        email: email,
      );

      emit(ForgetPasswordSuccessState());
    } catch (e) {
      emit(ForgetPasswordErrorState(e.toString()));
      rethrow;
    }
  }
}
