import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/presentation/widgets/snackbar.dart';
import '../bloc/transfusion_bloc.dart';
import 'transfusion_card.dart';

class TransfusionListView extends StatelessWidget {
  const TransfusionListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransfusionBloc, TransfusionState>(
      listener: (context, state) {
        if (state is TransfusionErrorState) {
          showError(context, state.message);
        }
      },
      builder: (context, state) {
        if (state is TransfusionLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AllTransfusionsLoadedState) {
          final transfusions = state.transfusions;

          if (transfusions.isEmpty) {
            return const Center(child: Text('No transfusions found.'));
          }

          return ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 400.h),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(8.0),
              itemCount: transfusions.length,
              itemBuilder: (context, index) {
                final transfusion = transfusions[index];
                return TransfusionCard(
                  transfusion: transfusion,
                );
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
