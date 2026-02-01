import 'package:dive_admin/features/add_course/view_models/cubit/add_course_cubit.dart';
import 'package:dive_admin/features/add_course/views/screens/add_course_screen.dart';
import 'package:dive_admin/features/course_details/views/screens/course_details_screen.dart';
import 'package:dive_admin/features/courses/view_models/cubit/courses_cubit.dart';
import 'package:dive_admin/features/courses/views/screens/courses_screen.dart';
import 'package:dive_admin/features/diver_details/view_models/cubit/diver_details_cubit.dart';
import 'package:dive_admin/features/diver_details/view_models/cubit/diver_trips_cubit.dart';
import 'package:dive_admin/features/diver_details/views/screens/diver_details_screen.dart';
import 'package:dive_admin/features/divers/view_models/cubit/divers_cubit.dart';
import 'package:dive_admin/features/divers/views/screens/divers_screen.dart';
import 'package:dive_admin/features/home/views/screens/home_screen.dart';
import 'package:dive_admin/features/tourist_details/views/screens/tourist_profile_screen.dart';
import 'package:dive_admin/features/tourists/view_models/cubit/tourists_cubit.dart';
import 'package:dive_admin/features/tourists/views/screens/tourists_screen.dart';
import 'package:dive_admin/features/trips/views/screens/trips_screen.dart';
import 'package:flutter/material.dart';
import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
    RouteNames.adminHomeScreen: (context) => const HomeScreen(),
    RouteNames.diversScreen: (context) => BlocProvider(
          create: (context) => DiversCubit(),
          child: DiversScreen(),
        ),
    RouteNames.usersScreen: (context) => BlocProvider(
          create: (context) => TouristsCubit(),
          child: TouristsScreen(),
        ),
    RouteNames.tripsScreen: (context) => TripsScreen(),
    RouteNames.diverDetailsScreen: (context) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => DiverDetailsCubit()),
            BlocProvider(create: (context) => DiverTripsCubit()),
          ],
          child: DiverDetailsScreen(),
        ),
    RouteNames.touristDetailsScreen: (context) => TouristDetailsScreen(),
    RouteNames.addCourseScreen: (context) => BlocProvider(
          create: (context) => AddCourseCubit(),
          child: AddCourseScreen(),
        ),
    RouteNames.coursesScreen: (context) => BlocProvider(
          create: (context) => CoursesCubit(),
          child: const CoursesScreen(),
        ),
    // RouteNames.courseDetailsScreen: (context) => CourseDetailScreen(),
  };
}
