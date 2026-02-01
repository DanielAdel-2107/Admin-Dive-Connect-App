import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/add_trip/view_models/cubit/add_trip_cubit.dart';
import 'package:dive_admin/features/add_trip/views/widgets/trip_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationSection extends StatelessWidget {
  const LocationSection({
    super.key,
    required this.tripLocationController,
  });

  final TextEditingController tripLocationController;

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AddTripCubit>();
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
      child: Card(
        elevation: 6,
        color: AppColors.thirdColor.withOpacity(0.8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: EdgeInsets.all(SizeConfig.width * 0.04),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TripTextFormField(
                      controller: tripLocationController,
                      label: 'Trip Location',
                      icon: Icons.location_on,
                      validator: (value) => value!.isEmpty
                          ? 'Please select a start location'
                          : null,
                      enable: false,
                    ),
                  ),
                  SizedBox(width: SizeConfig.width * 0.02),
                  IconButton(
                    icon: Icon(Icons.location_searching,
                        color: AppColors.kPrimaryColor),
                    onPressed: () {
                      cubit.chooseLocation(context: context, position: 'from');
                    },
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
