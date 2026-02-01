import 'package:bloc/bloc.dart';
import 'package:dive_admin/features/chats/views/screens/chats_screen.dart';
import 'package:dive_admin/features/courses/view_models/cubit/courses_cubit.dart';
import 'package:dive_admin/features/courses/views/screens/courses_screen.dart';
import 'package:dive_admin/features/new_diver_requests/view_models/cubit/new_diver_requests_cubit.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/new_diver_requests_screen_body.dart';
import 'package:dive_admin/features/home/models/nab_bar_item_model.dart';
import 'package:dive_admin/features/home/views/screens/home_screen.dart';
import 'package:dive_admin/features/trips_requests/views/screens/trips_requests_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';

class BottomNavCubit extends Cubit<int> {
  BottomNavCubit() : super(0);
  final List<Widget> screens = [
    HomeScreenBody(),
    BlocProvider(
      create: (context) => CoursesCubit(),
      child: CoursesScreen(),
    ),
    ChatsScreenBody(),
    BlocProvider(
      create: (context) => NewDiverRequestsCubit(),
      child: NewDiverRequestsScreenBody(),
    ),
    TripsRequestsScreenBody(),
  ];
  final List<NavBarItemModel> navBarItems = [
    NavBarItemModel(lable: "Home", icon: Iconsax.home),
    NavBarItemModel(lable: "Courses", icon: Iconsax.courthouse),
    NavBarItemModel(lable: "Chats", icon: CupertinoIcons.chat_bubble),
    NavBarItemModel(lable: "Divers", icon: Iconsax.driving),
    NavBarItemModel(lable: "Requests", icon: Icons.scuba_diving),
  ];

  void selectTab(int index) {
    emit(index); // Emit the new selected index
  }
}
