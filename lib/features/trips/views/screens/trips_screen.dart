import 'package:dive_admin/core/utilies/assets/images/app_images.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/add_trip/views/screens/add_trip_screen.dart';
import 'package:dive_admin/features/home/views/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dive_admin/features/trips/view_models/cubit/trips_cubit.dart';
import 'package:dive_admin/core/widgets/shimmer_loading_list.dart';
import 'package:shimmer/shimmer.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TripsCubit>(
      create: (context) => TripsCubit()..fetchTrips(),
      child: Scaffold(
          body: TripsScreenBody(),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => AddTripScreen()));
            },
            backgroundColor: AppColors.kSecondryColor,
            child: Icon(
              Icons.add,
              color: Colors.white,
            ),
          )),
    );
  }
}

class TripsScreenBody extends StatelessWidget {
  const TripsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.02,
      ),
      height: double.infinity,
      width: SizeConfig.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            CustopAppBar(
              title: "Trips",
            ),
            SizedBox(height: SizeConfig.height * 0.03),
            BlocBuilder<TripsCubit, TripsState>(
              builder: (context, state) {
                if (state is TripsLoading) {
                  return ShimmerLoadingList(
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: SizeConfig.width * 0.4,
                          margin: EdgeInsets.only(right: SizeConfig.width * 0.03),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.thirdColor.withOpacity(0.9),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image placeholder
                              ClipRRect(
                                borderRadius:
                                    BorderRadius.vertical(top: Radius.circular(12)),
                                child: Container(
                                  height: SizeConfig.height * 0.12,
                                  width: double.infinity,
                                  color: Colors.white,
                                ),
                              ),
                              // Text placeholders
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: SizeConfig.width * 0.025,
                                  vertical: SizeConfig.height * 0.01,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      height: SizeConfig.height * 0.018,
                                      color: Colors.white,
                                    ),
                                    SizedBox(height: SizeConfig.height * 0.005),
                                    Container(
                                      width: SizeConfig.width * 0.3,
                                      height: SizeConfig.height * 0.015,
                                      color: Colors.white,
                                    ),
                                    SizedBox(height: SizeConfig.height * 0.005),
                                    Container(
                                      width: SizeConfig.width * 0.25,
                                      height: SizeConfig.height * 0.015,
                                      color: Colors.white,
                                    ),
                                    SizedBox(height: SizeConfig.height * 0.007),
                                    Container(
                                      width: SizeConfig.width * 0.2,
                                      height: SizeConfig.height * 0.018,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else if (state is TripsSuccess) {
                  return SizedBox(
                    height: SizeConfig.height * 0.26,
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.width * 0.03),
                      scrollDirection: Axis.horizontal,
                      itemCount: state.trips.length,
                      itemBuilder: (context, index) {
                        final trip = state.trips[index];
                        return Container(
                          width: SizeConfig.width * 0.4,
                          margin:
                              EdgeInsets.only(right: SizeConfig.width * 0.03),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.thirdColor.withOpacity(0.9),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: Offset(0, 2))
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Diving image
                              ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(12)),
                                child: Image.network(
                                  trip.imageUrl,
                                  height: SizeConfig.height * 0.12,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              // Trip details
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: SizeConfig.width * 0.025,
                                  vertical: SizeConfig.height * 0.01,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(trip.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.title14WhiteBold),
                                    SizedBox(height: SizeConfig.height * 0.005),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on,
                                            size: SizeConfig.height * 0.015, color: Colors.white70),
                                        SizedBox(width: SizeConfig.width * 0.01),
                                        Expanded(
                                          child: Text(trip.tripLocation,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style:
                                                  AppTextStyles.title14White400),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: SizeConfig.height * 0.005),
                                    Row(
                                      children: [
                                        Icon(Icons.calendar_today,
                                            size: SizeConfig.height * 0.015, color: Colors.white70),
                                        SizedBox(width: SizeConfig.width * 0.01),
                                        Text(
                                            trip.createdAt
                                                .toLocal()
                                                .toIso8601String()
                                                .split('T')[0],
                                            style:
                                                AppTextStyles.title14White400),
                                      ],
                                    ),
                                    SizedBox(height: SizeConfig.height * 0.007),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text("Price:",
                                            style:
                                                AppTextStyles.title12WhiteBold),
                                        Text("\$${trip.price}",
                                            style: AppTextStyles
                                                .title14WhiteBold
                                                .copyWith(
                                              color: Colors.amber[300],
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                } else if (state is TripsFailure) {
                  return Center(child: Text("Error: ${state.errorMessage}"));
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            Expanded(
              child: TripsChart(
                title: "Trips",
              ),
            )
          ],
        ),
      ),
    );
  }
}
