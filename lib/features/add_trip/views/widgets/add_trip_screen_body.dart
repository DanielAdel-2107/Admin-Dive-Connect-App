import 'package:dive_admin/core/components/custom_elevated_button.dart';
import 'package:dive_admin/core/components/quick_alert.dart';
import 'package:dive_admin/core/utilies/assets/images/app_images.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/add_trip/view_models/cubit/add_trip_cubit.dart';
import 'package:dive_admin/features/add_trip/views/widgets/image_picker_section.dart';
import 'package:dive_admin/features/add_trip/views/widgets/location_section.dart';
import 'package:dive_admin/features/add_trip/views/widgets/section_header.dart';
import 'package:dive_admin/features/add_trip/views/widgets/trip_details_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quickalert/models/quickalert_type.dart';

class AddTripScreenBody extends StatelessWidget {
  const AddTripScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: BlocProvider(
        create: (context) => AddTripCubit(),
        child: BlocConsumer<AddTripCubit, AddTripState>(
          listener: (context, state) {
            if (state is AddTripSuccess) {
              context.popScreen();
              quickAlert(
                  type: QuickAlertType.success,
                  title: "Success",
                  text: "Trip added successfully");
            }
            if (state is AddTripFailure) {
              quickAlert(
                  type: QuickAlertType.error,
                  title: "Error",
                  text: state.errorMessage);
            }
          },
          builder: (context, state) {
            var cubit = context.read<AddTripCubit>();
            return SafeArea(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.width * 0.05,
                      vertical: SizeConfig.height * 0.02,
                    ),
                    child: Form(
                      key: cubit.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ImagePickerSection(
                            imagePath: cubit.file,
                            onTap: () {
                              cubit.pickTripImage();
                            },
                          ),
                          SizedBox(height: SizeConfig.height * 0.03),
                          SectionHeader(title: 'Trip Details'),
                          TripDetailsSection(
                            descriptionController: cubit.descriptionController,
                            nameController: cubit.tripNameController,
                            priceController: cubit.priceController,
                          ),
                          SizedBox(height: SizeConfig.height * 0.03),
                          SectionHeader(title: 'Location'),
                          LocationSection(
                            tripLocationController: cubit.tripLocationController,
                          ),
                          SizedBox(height: SizeConfig.height * 0.08),
                        ],
                      ),
                    ),
                  ),
                  state is AddTripLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : const SizedBox.shrink(),
                  Positioned(
                    bottom: SizeConfig.height * 0.01,
                    right: SizeConfig.width * 0.05,
                    left: SizeConfig.width * 0.05,
                    child: CustomElevatedButton(
                      name: 'Add Trip',
                      backgroundColor: AppColors.kPrimaryColor.withOpacity(0.7),
                      onPressed: () {
                        cubit.addTrip();
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
