import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:dive_admin/core/components/custom_icon_button.dart';
import 'package:dive_admin/core/utilies/assets/images/app_images.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/home/models/nab_bar_item_model.dart';
import 'package:dive_admin/features/home/view_models/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TripsChart extends StatefulWidget {
  final String title;

  const TripsChart({super.key, required this.title});
  @override
  _TripsChartState createState() => _TripsChartState();
}

class _TripsChartState extends State<TripsChart> {
  int selectedYear = 2025;
  List<int> years = [2023, 2024, 2025];
  final TooltipBehavior tooltipBehavior = TooltipBehavior(
    enable: true,
    color: AppColors.kPrimaryColor.withOpacity(0.8),
    textStyle: AppTextStyles.title16White400.copyWith(color: Colors.white),
  );

  List<TripData> getChartData(int year) {
    return [
      TripData(DateTime(year, 1), 120),
      TripData(DateTime(year, 2), 150),
      TripData(DateTime(year, 3), 130),
      TripData(DateTime(year, 4), 180),
      TripData(DateTime(year, 5), 200),
      TripData(DateTime(year, 6), 170),
      TripData(DateTime(year, 7), 190),
      TripData(DateTime(year, 8), 160),
      TripData(DateTime(year, 9), 140),
      TripData(DateTime(year, 10), 180),
      TripData(DateTime(year, 11), 210),
      TripData(DateTime(year, 12), 190),
    ];
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = SizeConfig.width;
    double screenHeight = SizeConfig.height;

    return SizedBox(
      height: screenHeight * 0.5,
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.03, vertical: screenHeight * 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(screenWidth * 0.04),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: screenWidth * 0.005,
              blurRadius: screenWidth * 0.02,
              offset: Offset(0, screenWidth * 0.01),
            ),
          ],
        ),
        child: Column(
          children: [
            // Dropdown for selecting the year
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: DropdownButton<int>(
                value: selectedYear,
                items: years.map((year) {
                  return DropdownMenuItem<int>(
                    value: year,
                    child: Text(
                      year.toString(),
                      style: AppTextStyles.title16White400
                          .copyWith(color: Colors.white),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedYear = value!;
                  });
                },
                dropdownColor: AppColors.kPrimaryColor.withOpacity(0.8),
                style:
                    AppTextStyles.title16White400.copyWith(color: Colors.white),
                icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                // Add a white underline for the dropdown
                underline: Container(
                  height: 2,
                  color: Colors.white,
                ),
              ),
            ),
            Text(
              '${widget.title} Trends Over ${DateFormat('yyyy').format(DateTime(selectedYear))}',
              style:
                  AppTextStyles.title24WhiteBold.copyWith(color: Colors.white),
            ),
            // Add a white line under the title
            SizedBox(height: screenHeight * 0.01),
            Divider(
              color: Colors.white,
              thickness: 1,
              indent: screenWidth * 0.1,
              endIndent: screenWidth * 0.1,
            ),
            SizedBox(height: screenHeight * 0.01),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: screenWidth * 1.5,
                  height: screenHeight * 0.55,
                  child: SfCartesianChart(
                    plotAreaBorderWidth: 0,
                    backgroundColor: Colors.transparent,
                    title: ChartTitle(
                      text: 'Monthly ${widget.title} Trends',
                      textStyle: AppTextStyles.title20WhiteBold
                          .copyWith(color: Colors.white),
                    ),
                    tooltipBehavior: tooltipBehavior,
                    primaryXAxis: DateTimeAxis(
                      title: AxisTitle(
                        text: 'Month',
                        textStyle: AppTextStyles.title16White400
                            .copyWith(color: Colors.white),
                      ),
                      dateFormat: DateFormat('MMM', 'en'),
                      majorGridLines: MajorGridLines(
                        width: 0.5,
                        color: Colors.white.withOpacity(0.3),
                      ),
                      minorGridLines: MinorGridLines(
                        width: 0.2,
                        color: Colors.white.withOpacity(0.1),
                      ),
                      interval: 1,
                      axisLine: AxisLine(width: 0),
                      // Set axis labels (month names) to white
                      labelStyle: AppTextStyles.title16White400
                          .copyWith(color: Colors.white),
                    ),
                    primaryYAxis: NumericAxis(
                      title: AxisTitle(
                        text: 'Number of ${widget.title}',
                        textStyle: AppTextStyles.title16White400
                            .copyWith(color: Colors.white),
                      ),
                      minimum: 100,
                      maximum: 220,
                      interval: 20,
                      majorGridLines: MajorGridLines(
                        width: 0.5,
                        color: Colors.white.withOpacity(0.3),
                      ),
                      axisLine: AxisLine(width: 0),
                      // Set axis labels (numbers) to white
                      labelStyle: AppTextStyles.title16White400
                          .copyWith(color: Colors.white),
                    ),
                    series: <CartesianSeries<TripData, DateTime>>[
                      SplineSeries<TripData, DateTime>(
                        dataSource: getChartData(selectedYear),
                        xValueMapper: (TripData data, _) => data.date,
                        yValueMapper: (TripData data, _) => data.trips,
                        name: '${widget.title}',
                        color: AppColors.kPrimaryColor,
                        width: 3,
                        markerSettings: MarkerSettings(
                          isVisible: true,
                          color: Colors.white,
                          borderColor: Colors.white,
                          borderWidth: 2,
                          width: 8,
                          height: 8,
                        ),
                        animationDuration: 1500,
                        splineType: SplineType.cardinal,
                        cardinalSplineTension: 0.5,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TripData {
  final DateTime date;
  final double trips;

  TripData(this.date, this.trips);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.01,
        ),
        height: SizeConfig.height,
        width: SizeConfig.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.backgroundImage),
            fit: BoxFit.cover,
          ),
        ),
        child: BlocProvider(
          create: (context) => BottomNavCubit(),
          child: BlocBuilder<BottomNavCubit, int>(
            builder: (context, state) {
              return SafeArea(
                child: Column(
                  children: [
                    CustopAppBar(
                      title: "Dashboard",
                    ),
                    SizedBox(height: SizeConfig.height * 0.015),
                    Expanded(
                      child: context.read<BottomNavCubit>().screens[state],
                    ),
                    CustomBottomNavBar(
                      state: state,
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

class CustopAppBar extends StatelessWidget {
  const CustopAppBar({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SizeConfig.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: CustomIconButton(
              icon: Icons.menu,
              onPressed: () {},
            ),
          ),
          Text(title, style: AppTextStyles.title24WhiteBold),
          CircleAvatar(
            backgroundImage: AssetImage(AppImages.maleImage),
          ),
        ],
      ),
    );
  }
}

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: SizeConfig.height * 0.12,
            width: SizeConfig.width * 0.8,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.kPrimaryColor, width: 1.5),
              color: AppColors.kPrimaryColor.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.05,
                vertical: SizeConfig.height * 0.01,
              ),
              child: Row(
                children: [
                  Image.asset(
                    AppImages.masterCardImage,
                    height: SizeConfig.height * 0.06,
                  ),
                  SizedBox(width: SizeConfig.width * 0.05),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Daniel Alex", style: AppTextStyles.title20WhiteBold),
                      Text("1234 1234 1234 1234",
                          style: AppTextStyles.title14White400),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            DashBoardInfoCard(
              icon: Icons.person,
              title: "Tourists",
              value: "2",
              route: RouteNames.usersScreen,
            ),
            DashBoardInfoCard(
              icon: Icons.scuba_diving_rounded,
              title: "Diving Trips",
              value: "3",
              route: RouteNames.tripsScreen,
            ),
            DashBoardInfoCard(
              icon: Iconsax.driving,
              title: "Divers",
              value: "1",
              route: RouteNames.diversScreen,
            ),
          ]),
          SizedBox(height: SizeConfig.height * 0.02),
          SizedBox(
              height: SizeConfig.height * 0.6,
              child: TripsChart(
                title: "Income",
              )),
        ],
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.state,
  });
  final int state;

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<BottomNavCubit>();
    return Container(
      height: SizeConfig.height * 0.1,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.kPrimaryColor, width: 1.5),
        color: AppColors.kPrimaryColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          cubit.navBarItems.length,
          (index) => GestureDetector(
            onTap: () => cubit.selectTab(index),
            child: CustomBottomNavBarItem(
              navBarItemModel: cubit.navBarItems[index],
              isSelected: index == state,
            ),
          ),
        ),
      ),
    );
  }
}

class CustomBottomNavBarItem extends StatelessWidget {
  const CustomBottomNavBarItem({
    super.key,
    required this.navBarItemModel,
    required this.isSelected,
  });
  final NavBarItemModel navBarItemModel;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.007),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
      ),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.kPrimaryColor.withOpacity(0.7)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppColors.kPrimaryColor.withOpacity(0.3),
                  blurRadius: 6,
                  spreadRadius: 1,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedScale(
            scale: isSelected ? 1.1 : 1.0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Icon(
              navBarItemModel.icon,
              size: isSelected
                  ? SizeConfig.height * 0.03
                  : SizeConfig.height * 0.025,
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.8),
            ),
          ),
          if (isSelected) SizedBox(height: SizeConfig.height * 0.005),
          if (isSelected)
            AnimatedOpacity(
              opacity: isSelected ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: Text(
                navBarItemModel.lable,
                style: AppTextStyles.title14WhiteBold.copyWith(
                  color:
                      isSelected ? Colors.white : Colors.white.withOpacity(0.5),
                ),
              ),
            ),
          if (isSelected)
            Container(
              margin: EdgeInsets.only(top: SizeConfig.height * 0.005),
              height: 2,
              width: SizeConfig.width * 0.06,
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}

class DashBoardInfoCard extends StatelessWidget {
  const DashBoardInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.route,
  });
  final IconData icon;
  final String title;
  final String value;
  final String route;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.width * 0.3,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.5),
        borderRadius: BorderRadius.circular(20),
        color: AppColors.thirdColor.withOpacity(0.8),
      ),
      child: GestureDetector(
        onTap: () => context.pushScreen(route),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: SizeConfig.width * 0.08,
            ),
            Text(title, style: AppTextStyles.title16White400),
            // Text(value, style: AppTextStyles.title20WhiteBold),
          ],
        ),
      ),
    );
  }
}
