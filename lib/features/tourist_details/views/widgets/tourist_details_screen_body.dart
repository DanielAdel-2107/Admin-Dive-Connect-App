import 'package:dive_admin/core/components/custom_elevated_button.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/tourist_details/view_models/cubit/get_tourist_profile_cubit.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/custom_decoration_background.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/loading_lottie.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/profile_header.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/tourist_diving_details.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/tourist_personal_details.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TouristDetailsScreenBody extends StatelessWidget {
  const TouristDetailsScreenBody({
    super.key,
    required this.touristId,
  });

  final String touristId;
  @override
  Widget build(BuildContext context) {
    return CustomDecorationBackground(
      child: BlocProvider(
        create: (context) =>
            GetTouristProfileCubit(id: touristId)..getTouristProfile(),
        child: BlocBuilder<GetTouristProfileCubit, GetTouristProfileState>(
          builder: (context, state) {
            if (state is GetTouristProfileLoading) {
              return const LoadingLottie();
            }
            if (state is GetTouristProfileFailure) {
              return CustomFailureMesage(errorMessage: state.error);
            }
            var tourist = context.read<GetTouristProfileCubit>().tourist!;
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.03,
                  vertical: SizeConfig.height * 0.01,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProfileHeader(
                        touristName: tourist.fullName,
                        touristImage: tourist.profileImageUrl,
                        touristNationality: tourist.nationality),
                    SizedBox(height: SizeConfig.height * 0.02),
                    TouristDivingDetails(tourist: tourist),
                    SizedBox(height: SizeConfig.height * 0.02),
                    TouristPersonalDetails(tourist: tourist),
                    SizedBox(height: SizeConfig.height * 0.04),
                    CustomElevatedButton(
                        name: "Chat with Tourist", onPressed: () {}),
                    SizedBox(height: SizeConfig.height * 0.02),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
