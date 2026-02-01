import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class DiverCoursesTab extends StatelessWidget {
  const DiverCoursesTab({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات نموذجية للكورسات
    List<Map<String, dynamic>> courses = [
      {
        'title': 'Open Water Diver',
        'date': 'Completed: 15 Jan 2023',
        'status': 'Completed',
        'color': Colors.green,
      },
      {
        'title': 'Advanced Open Water',
        'date': 'In Progress',
        'status': '80%',
        'color': Colors.orange,
      },
      {
        'title': 'Rescue Diver',
        'date': 'Not Started',
        'status': 'Pending',
        'color': Colors.grey,
      },
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
      itemCount: courses.length,
      separatorBuilder: (context, index) =>
          SizedBox(height: SizeConfig.height * 0.02),
      itemBuilder: (context, index) {
        final course = courses[index];
        return Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.all(SizeConfig.width * 0.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      course['title']!,
                      style: AppTextStyles.title18BlackBold,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.width * 0.03,
                        vertical: SizeConfig.height * 0.005,
                      ),
                      decoration: BoxDecoration(
                        color: course['color'] as Color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        course['status']!,
                        style: AppTextStyles.title12WhiteBold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                Text(
                  course['date']!,
                  style: AppTextStyles.title14Grey,
                ),
                if (course['status'] == '80%')
                  Column(
                    children: [
                      SizedBox(height: SizeConfig.height * 0.01),
                      LinearProgressIndicator(
                        value: 0.8,
                        backgroundColor: Colors.grey[300],
                        color: Colors.blue,
                        minHeight: SizeConfig.height * 0.01,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

