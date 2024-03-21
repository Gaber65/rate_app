import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rate_app/controller/home_cubit/home_cubit.dart';
import 'package:rate_app/core/utils/app_color.dart';
import 'package:uuid/uuid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: BlocProvider(
            create: (context) => HomeCubit()..getAllStudents(),
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                var cubit = HomeCubit.get(context);
                return (state is GetAllStudentSuccessState)
                    ? ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        padding:
                            EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                        shrinkWrap: true,
                        itemBuilder: (context, index)
                        {
                          int colonIndex = cubit.allStudent[index].level.indexOf(":");
                          String extractedString = cubit.allStudent[index].level.substring(0, colonIndex);
                          String level = extractedString.trim();

                          return Container(
                            padding: EdgeInsetsDirectional.symmetric(
                                horizontal: 15.w, vertical: 10.h),
                            decoration: BoxDecoration(
                              color: AppColors.myGrey.withOpacity(0.2),
                              borderRadius: BorderRadiusDirectional.circular(15.r),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                 '${index  + 1}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .apply(
                                      fontSizeFactor: 1.1.sp,
                                      color: AppColors.dark),
                                ),
                                SizedBox(width: 8.w,),
                                Column(
                                  children: [
                                    SizedBox(
                                      width: 220.w,
                                      child: Text(
                                        cubit.allStudent[index].studentName,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall!
                                            .apply(
                                            fontSizeFactor: 1.1.sp,
                                            color: AppColors.dark),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 220.w,
                                      child: Text(
                                        level,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall!
                                            .apply(
                                            fontSizeFactor: 1.1.sp,
                                            color: Colors.grey),
                                      ),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                Column(
                                  children: [
                                    Text(
                                      '${cubit.allStudent[index].DegreeOfConservation.toInt()}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .apply(
                                          fontSizeFactor: 1.1.sp,
                                          color: AppColors.dark),
                                    ),
                                    Text(
                                      '${cubit.allStudent[index].TajweedDegree.toInt()}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall!
                                          .apply(
                                          fontSizeFactor: 1.1.sp,
                                          color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => SizedBox(
                          height: 20.h,
                        ),
                        itemCount: cubit.allStudent.length,
                      )
                    : Center(child: CircularProgressIndicator(color: AppColors.primaryColor,));
              },
            ),
          ),
        ),
      ),
    );
  }
}
