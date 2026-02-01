import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/diver_details/view_models/cubit/diver_details_cubit.dart';
import 'package:flutter/material.dart';
import 'package:dive_admin/features/diver_details/views/widgets/info_section.dart';
import 'package:dive_admin/features/diver_details/views/widgets/skills_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class DiverProfileTab extends StatelessWidget {
  const DiverProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    var diverModel = context.read<DiverDetailsCubit>().diverModel!;
    // بيانات الغواص
    final diverInfo = {
      'Personal Info': {
        'Email': (diverModel.fullName).replaceFirst(" ", "").toLowerCase()+"@gmail.com",
        'Phone': diverModel.phoneNumber,
        'Birth Date': DateFormat('dd MMM yyyy').format(diverModel.dateOfBirth!),
        'Nationality': diverModel.nationality,
      },
      'Diving Info': {
        'Certification Level': 'Advanced Open Water',
        'Certification Number': 'PADI-123456',
        'Total Dives': '87',
        'Last Medical Check': '10 Feb 2023',
      },
      'Emergency Contact': {
        'Name': 'Mohamed Ali',
        'Relation': 'Brother',
        'Phone': '+201098765432',
      },
    };

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.01,
      ),
      child: Column(
        children: [
          // بطاقة المعلومات الشخصية المحدثة
          InfoSection(
            title: "Personal Information",
            icon: Icons.person_outline,
            color: Colors.blueAccent,
            items: diverInfo['Personal Info']!,
          ),

          // بطاقة معلومات الغوص المحدثة
          InfoSection(
            title: "Diving Information",
            icon: Icons.water,
            color: Colors.tealAccent,
            items: diverInfo['Diving Info']!,
          ),
          InfoSection(
            title: "Emergency Contact",
            icon: Icons.emergency,
            color: Colors.redAccent,
            items: diverInfo['Emergency Contact']!,
          ),
          SkillsSection(),
        ],
      ),
    );
  }
}
