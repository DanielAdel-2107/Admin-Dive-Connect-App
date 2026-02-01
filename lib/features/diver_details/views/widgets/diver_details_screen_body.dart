import 'package:dive_admin/core/components/custom_elevated_button.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/course_details/views/widgets/course_details_app_bar.dart';
import 'package:dive_admin/features/diver_details/view_models/cubit/diver_details_cubit.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_courses_tab.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_image.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_profile_tab.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_trips_tap.dart';
import 'package:dive_admin/features/trips_requests/views/widgets/custom_tab_bar.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/loading_lottie.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_background.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_divider.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiverDetailsScreenBody extends StatelessWidget {
  const DiverDetailsScreenBody({super.key, required this.diverId});
  final String diverId;
  @override
  Widget build(BuildContext context) {
    context.read<DiverDetailsCubit>().getDiverDetails(id: diverId);
    return CustomBackground(
      child: SafeArea(
        child: DefaultTabController(
          length: 3,
          child: BlocBuilder<DiverDetailsCubit, DiverDetailsState>(
            buildWhen: (previous, current) =>
                current is GetDiverDetailsFailure ||
                current is GetDiverDetailsLoading ||
                current is GetDiverDetailsSuccess,
            builder: (context, state) {
              if (state is GetDiverDetailsFailure) {
                return CustomFailureMesage(errorMessage: state.error);
              }
              if (state is GetDiverDetailsLoading) {
                return LoadingLottie();
              }
              var diverModel = context.read<DiverDetailsCubit>().diverModel!;
              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.03,
                  vertical: SizeConfig.height * 0.01,
                ),
                child: Column(
                  children: [
                    CustomAppBar(title: "Diver Details"),
                    CustomDivider(),
                    SizedBox(height: SizeConfig.height * 0.01),
                    DiverImage(diverImage: diverModel.profileImageUrl),
                    SizedBox(height: SizeConfig.height * 0.015),
                    Text(
                      diverModel.fullName,
                      style: AppTextStyles.title20WhiteBold,
                    ),
                    Text(
                      "Advanced Diver | PADI Certified",
                      style: AppTextStyles.title16White500,
                    ),
                    SizedBox(height: SizeConfig.height * 0.02),
                    CustomTabBar(
                      tabs: ["Profile", "Dive Courses", "Dive Trips"],
                    ),
                    SizedBox(height: SizeConfig.height * 0.02),
                    Expanded(
                      child: TabBarView(
                        children: [
                          DiverProfileTab(),
                          DiverCoursesTab(),
                          DiverTripsTab(
                            diverId: diverId,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: SizeConfig.height * 0.02),
                    CustomElevatedButton(
                      name: "Chat with Diver",
                      onPressed: () {},
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
