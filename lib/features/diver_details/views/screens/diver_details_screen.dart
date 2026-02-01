import 'dart:developer';
import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:dive_admin/core/components/custom_icon_button.dart';
import 'package:dive_admin/core/utilies/assets/images/app_images.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/diver_details/models/diver_model.dart';
import 'package:dive_admin/features/diver_details/view_models/cubit/diver_details_cubit.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_review_card.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_summary_section.dart';
import 'package:dive_admin/features/diver_details/views/widgets/rating_summary_row.dart';
import 'package:dive_admin/features/diver_details/views/widgets/ratings_progress_section.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_background.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiverDetailsScreen extends StatelessWidget {
  const DiverDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // جيب الـ id من الـ arguments (بدلاً من الـ model كامل)
    final args = ModalRoute.of(context)!.settings.arguments as String; // غيرها لـ String id
    return BlocProvider(
      create: (context) => DiverDetailsCubit()..getDiverDetails(id: args),
      child: Scaffold(
        body: CustomBackground(
          child: BlocBuilder<DiverDetailsCubit, DiverDetailsState>(
            builder: (context, state) {
              if (state is GetDiverDetailsLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              } else if (state is GetDiverDetailsFailure) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Error: ${state.error}',
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      ElevatedButton(
                        onPressed: () => context.read<DiverDetailsCubit>().getDiverDetails(id: args),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              } else if (state is GetDiverDetailsSuccess) {
                final cubit = context.read<DiverDetailsCubit>();
                final diver = cubit.diverModel;
                if (diver == null) {
                  return const Center(child: Text('No data available', style: TextStyle(color: Colors.white)));
                }
                return Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: SizeConfig.height * 0.075,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            DiverHeaderWidget(
                              diver: diver,
                              onBackPressed: () => Navigator.pop(context),
                              onUploadPressed: () {},
                            ),
                            SizedBox(height: SizeConfig.height * 0.025),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.width * 0.03,
                              ),
                              child: Column(
                                children: [
                                  DiverNameRow(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Verified Badge
                                  VerifiedBadge(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Personal Info Card
                                  PersonalInfoCard(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Experience Card
                                  ExperienceCard(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Certifications Card
                                  CertificationsCard(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Services Card
                                  ServicesCard(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Languages Card
                                  LanguagesCard(diver: diver),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Summary Section
                                  DiverSummarySection(diver: diver, context: context),
                                  SizedBox(height: SizeConfig.height * 0.02),
                                  // Ratings and Reviews
                                  RatingSummaryRow(),
                                  RatingsProgressSection(),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
              return const SizedBox(); // Initial state
            },
          ),
        ),
      ),
    );
  }
}

// باقي الـ widgets زي ما هي، معتمدة على تمرير الـ diver كـ parameter
// (هتشتغل عادي داخل الـ BlocBuilder success state)

class DiverHeaderWidget extends StatelessWidget {
  final DiverModel diver;
  final VoidCallback onBackPressed;
  final VoidCallback onUploadPressed;
  const DiverHeaderWidget({
    super.key,
    required this.diver,
    required this.onBackPressed,
    required this.onUploadPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeConfig.height * 0.3,
      padding: EdgeInsets.only(
        top: SizeConfig.height * 0.03,
      ),
      decoration: BoxDecoration(
        image:  DecorationImage(
          image: AssetImage(AppImages.diverPainterImage),
          fit: BoxFit.cover,
        ),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.kPrimaryColor,
            AppColors.kSecondryColor.withOpacity(0.8),
          ],
          stops: const [0.0, 1.0],
        ),
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              iconColor: Colors.white,
              onPressed: onBackPressed,
            ),
            CircleAvatar(
              radius: SizeConfig.width * 0.2,
              backgroundImage: NetworkImage(diver.profileImageUrl),
              backgroundColor: Colors.white.withOpacity(0.2),
            ),
            CustomIconButton(
              icon: Icons.file_upload_outlined,
              iconColor: Colors.white,
              onPressed: onUploadPressed,
            ),
          ],
        ),
      ),
    );
  }
}

class DiverNameRow extends StatelessWidget {
  final DiverModel diver;
  const DiverNameRow({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            diver.fullName,
            style: AppTextStyles.title24WhiteBold,
          ),
        ),
        SizedBox(width: SizeConfig.width * 0.025),
        Container(
          padding: EdgeInsets.all(SizeConfig.width * 0.007),
          decoration: BoxDecoration(
            color: AppColors.thirdColor,
            border: Border.all(color: Colors.white, width: 0.6),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: SizeConfig.width * 0.05,
          ),
        ),
        SizedBox(width: SizeConfig.width * 0.025),
      ],
    );
  }
}

class VerifiedBadge extends StatelessWidget {
  final DiverModel diver;
  const VerifiedBadge({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    if (!diver.verified) return const SizedBox.shrink();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: SizeConfig.height * 0.0075,
      ),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(SizeConfig.width * 0.05),
        border: Border.all(color: AppColors.accent, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, color: AppColors.accent, size: SizeConfig.width * 0.04),
          SizedBox(width: SizeConfig.width * 0.01),
          Text(
            'Verified Diver',
            style: AppTextStyles.title14White500.copyWith(color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}

class PersonalInfoCard extends StatelessWidget {
  final DiverModel diver;
  const PersonalInfoCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: 'Personal Info',
      icon: Icons.person,
      children: [
        _buildInfoRow(context, 'Phone', diver.phoneNumber, Icons.phone),
        _buildInfoRow(context, 'Date of Birth', diver.dateOfBirth?.toLocal().toString().split(' ')[0] ?? 'N/A', Icons.cake),
        _buildInfoRow(context, 'Nationality', diver.nationality, Icons.flag),
      ],
    );
  }
}

class ExperienceCard extends StatelessWidget {
  final DiverModel diver;
  const ExperienceCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: 'Experience',
      icon: Icons.explore,
      children: [
        _buildInfoRow(context, 'Years of Experience', '${diver.divingExperienceYears} years', Icons.timer),
        _buildInfoRow(context, 'Logged Dives', diver.numberOfLoggedDives?.toString() ?? 'N/A', Icons.countertops),
        _buildInfoRow(context, 'Diving Locations', diver.divingLocations, Icons.location_on),
      ],
    );
  }
}

class CertificationsCard extends StatelessWidget {
  final DiverModel diver;
  const CertificationsCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: 'Certifications',
      icon: Icons.card_membership,
      children: [
        _buildInfoRow(context, 'CDWS Card Number', diver.cdwsCardNumber, Icons.credit_card),
        _buildInfoRow(context, 'Expiry Date', diver.cdwsCardExpiryDate.toLocal().toString().split(' ')[0], Icons.date_range),
        if (diver.cdwsCardPhotoUrl.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: SizeConfig.height * 0.01),
            child: GestureDetector(
              onTap: () {
                // Navigate to full image view
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      appBar: AppBar(title: const Text('CDWS Card')),
                      body: Center(child: Image.network(diver.cdwsCardPhotoUrl)),
                    ),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(SizeConfig.width * 0.02),
                child: Image.network(
                  diver.cdwsCardPhotoUrl,
                  height: SizeConfig.height * 0.125,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        _buildInfoRow(context, 'Other Certifications', diver.certifications, Icons.list_alt),
      ],
    );
  }
}

class ServicesCard extends StatelessWidget {
  final DiverModel diver;
  const ServicesCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: 'Services',
      icon: Icons.build,
      children: [
        _buildInfoRow(context, 'Provides Equipment', diver.providesEquipment ? 'Yes' : 'No', Icons.inventory_2),
        _buildInfoRow(context, 'Affiliated Dive Center', diver.affiliatedDiveCenter ?? 'Independent', Icons.business),
        _buildInfoRow(context, 'Trip Types', diver.tripTypes, Icons.directions_boat),
      ],
    );
  }
}

class LanguagesCard extends StatelessWidget {
  final DiverModel diver;
  const LanguagesCard({
    super.key,
    required this.diver,
  });

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: 'Languages',
      icon: Icons.language,
      children: [
        Wrap(
          spacing: SizeConfig.width * 0.02,
          runSpacing: SizeConfig.height * 0.005,
          children: diver.languages.map((lang) => Chip(
            label: Text(lang, style: AppTextStyles.title12WhiteBold),
            backgroundColor: AppColors.thirdColor.withOpacity(0.7),
            side: BorderSide(color: Colors.white.withOpacity(0.5)),
          )).toList(),
        ),
      ],
    );
  }
}

Widget _buildGlassCard(BuildContext context, {required String title, required IconData icon, required List<Widget> children}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(SizeConfig.width * 0.04),
    decoration: BoxDecoration(
      color: AppColors.glassBg,
      borderRadius: BorderRadius.circular(SizeConfig.width * 0.04),
      border: Border.all(color: AppColors.glassBorder, width: 1),
      boxShadow: [
        BoxShadow(
          color: AppColors.kSecondryColor.withOpacity(0.1),
          blurRadius: SizeConfig.width * 0.025,
          offset: Offset(0, SizeConfig.height * 0.01),
        ),
      ],
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.transparent,
          AppColors.kPrimaryColor.withOpacity(0.05),
        ],
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white.withOpacity(0.8), size: SizeConfig.width * 0.05),
            SizedBox(width: SizeConfig.width * 0.02),
            Text(
              title,
              style: AppTextStyles.title18WhiteW500,
            ),
          ],
        ),
        Divider(color: Colors.white24, height: SizeConfig.height * 0.025),
        ...children,
      ],
    ),
  );
}

Widget _buildInfoRow(BuildContext context, String label, String value, IconData icon) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.005),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white.withOpacity(0.6), size: SizeConfig.width * 0.04),
        SizedBox(width: SizeConfig.width * 0.02),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTextStyles.title14White500,
              children: [
                TextSpan(
                  text: '$label: ',
                  style: AppTextStyles.title14White500.copyWith(fontWeight: FontWeight.w500),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// Update DiverStatsCard to use diver data if needed (placeholder for now, enhance with actual stats)
class DiverStatsCard extends StatelessWidget {
  const DiverStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildGlassCard(
      context,
      title: 'Quick Stats',
      icon: Icons.analytics,
      children: [
        // Add dynamic stats here, e.g., response time, availability
        _buildInfoRow(context, 'Availability', 'High Season', Icons.schedule),
        _buildInfoRow(context, 'Response Rate', '95%', Icons.speed),
      ],
    );
  }
}