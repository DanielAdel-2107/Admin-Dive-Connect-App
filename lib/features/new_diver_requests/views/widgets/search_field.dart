import 'package:dive_admin/features/chats/views/screens/chats_screen.dart';
import 'package:dive_admin/features/new_diver_requests/view_models/cubit/new_diver_requests_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      hintText: "Search Divers...",
      onChanged: (value) {
        context
            .read<NewDiverRequestsCubit>()
            .searchDiversRequests(query: value);
      },
    );
  }
}
