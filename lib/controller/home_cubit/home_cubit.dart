import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:rate_app/model/student_info_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get(context) => BlocProvider.of(context);

  List<StudentInfoModel> allStudent = [];

  Future<List<StudentInfoModel>> getAllStudents() async {
    try {
      emit(GetAllStudentLoadingState());
     await FirebaseFirestore.instance
          .collection('students')
          .snapshots()
          .listen((event) {
            allStudent.clear();
        event.docs.forEach((student) {
print(student.data());
          allStudent.add(StudentInfoModel.fromJson(student.data()));
        });
        print(allStudent);
        print(allStudent.length);
      });
      emit(GetAllStudentSuccessState());
      return allStudent;
    } catch (error) {
      emit(GetAllStudentErrorState(error.toString()));
      rethrow;
    }
  }
}
