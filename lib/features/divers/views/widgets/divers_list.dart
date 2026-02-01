import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/divers/view_models/cubit/divers_cubit.dart';
import 'package:dive_admin/features/divers/views/widgets/diver_card.dart';
import 'package:dive_admin/features/divers/views/widgets/diver_shimmer_card.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiversList extends StatelessWidget {
  const DiversList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.height * 0.08,
      child: BlocBuilder<DiversCubit, DiversState>(
        builder: (context, state) {
          if (state is GetDiversLoading) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.02,
              ),
              itemCount: 5,
              itemBuilder: (context, index) => DiverCardShimmer(
                key: ValueKey("shimmer_$index"),
              ),
            );
          }
          if (state is GetDiversFailure) {
            return CustomFailureMesage(errorMessage: state.errorMessage);
          }

          var divers = context.read<DiversCubit>().diversList;

          return ListView.builder(
            itemCount: divers.length,
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.02,
            ),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.pushScreen(
                    RouteNames.diverDetailsScreen,
                    arguments: divers[index].id,
                  );
                },
                child: DiverCard(
                  key: ValueKey(divers[index].id),
                  diver: divers[index],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
