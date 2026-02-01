import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/tourists/view_models/cubit/tourists_cubit.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_failure_message.dart';
import 'package:dive_admin/features/tourists/views/widgets/tourist_card.dart';
import 'package:dive_admin/features/tourists/views/widgets/tourist_card_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TouristsList extends StatelessWidget {
  const TouristsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.height * 0.2,
      child: BlocBuilder<TouristsCubit, TouristsState>(
        buildWhen: (previous, current) =>
            current is GetTouristsLoading ||
            current is GetTouristsSuccess ||
            current is GetTouristsFailure,
        builder: (context, state) {
          if (state is GetTouristsLoading) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.02,
              ),
              itemCount: 5,
              itemBuilder: (context, index) => TouristCardShimmer(
                key: ValueKey(index),
              ),
            );
          }
          if (state is GetTouristsFailure) {
            return CustomFailureMesage(errorMessage: state.errorMessage);
          }

          var tourists = context.read<TouristsCubit>().touristsList;
          return ListView.builder(
            itemCount: tourists.length,
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.02,
            ),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.pushScreen(
                    RouteNames.touristDetailsScreen,
                    arguments: tourists[index].id,
                  );
                },
                child: TouristCard(
                  key: ValueKey(tourists[index].id),
                  userModel: tourists[index],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
