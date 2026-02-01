import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/new_diver_requests_list_view.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/search_field.dart';
import 'package:flutter/material.dart';

class NewDiverRequestsScreenBody extends StatelessWidget {
  const NewDiverRequestsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: SizeConfig.width * 0.02,
        right: SizeConfig.width * 0.02,
        top: SizeConfig.height * 0.02,
        bottom: SizeConfig.height * 0.01,
      ),
      child: Column(
        children: [
          SearchField(),
          SizedBox(height: SizeConfig.height * 0.03),
          NewDiversRequestsListView(),
        ],
      ),
    );
  }
}

