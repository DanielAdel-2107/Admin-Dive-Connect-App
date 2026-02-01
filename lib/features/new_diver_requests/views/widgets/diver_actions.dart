import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/action_button.dart';
import 'package:flutter/material.dart';

class DiverActions extends StatelessWidget {
  const DiverActions({
    super.key,
    this.onApprove,
    this.onReject,
    required this.approveLoading,
    required this.rejectLoading,
  });

  final VoidCallback? onApprove;
  final VoidCallback? onReject;
  final bool approveLoading;
  final bool rejectLoading;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ActionButton(
          label: 'Approve',
          icon: Icons.check,
          color: Colors.green,
          onTap: onApprove,
          isLoading: approveLoading,
        ),
        SizedBox(width: SizeConfig.width * 0.02),
        ActionButton(
          label: 'Reject',
          icon: Icons.close,
          color: Colors.red,
          onTap: onReject,
          isLoading: rejectLoading,
        ),
      ],
    );
  }
}
