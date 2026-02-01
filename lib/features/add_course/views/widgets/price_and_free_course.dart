import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/add_course/view_models/cubit/add_course_cubit.dart';
import 'package:dive_admin/features/add_course/views/widgets/animated_glass_switch.dart';
import 'package:dive_admin/features/add_course/views/widgets/glass_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PriceAndFreeRow extends StatelessWidget {
  const PriceAndFreeRow({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddCourseCubit>();
    return BlocBuilder<AddCourseCubit, AddCourseState>(
      buildWhen: (p, c) => c is TogglePaidCourseState,
      builder: (context, state) {
        return Column(
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return SizeTransition(
                  sizeFactor: CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOut,
                  ),
                  child: child,
                );
              },
              child: !cubit.isFreeCourse
                  ? Row(
                      key: const ValueKey("priceRow"),
                      children: [
                         Expanded(
                          child: GlassTextField(
                            label: "Price (EGP)",
                            hint: "999",
                            icon: Icons.attach_money_rounded,
                            keyboardType: TextInputType.number,
                            controller: cubit.priceController,
                          ),
                        ),
                        SizedBox(width: SizeConfig.width * 0.02),
                         Expanded(
                          child: GlassTextField(
                            label: "Discounted Price",
                            hint: "799",
                            icon: Icons.local_offer_rounded,
                            keyboardType: TextInputType.number,
                            controller: cubit.discountController,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(key: ValueKey("emptyBox")),
            ),
            if (!cubit.isFreeCourse) SizedBox(height: SizeConfig.height * 0.02),
            AnimatedGlassSwitch(
              value: cubit.isFreeCourse,
              onChanged: (value) {
                cubit.togglePaidCourse(value);
              },
            )
          ],
        );
      },
    );
  }
}
