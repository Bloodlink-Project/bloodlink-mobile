import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/widgets/bottom_nav_bar.dart';
import '../../../../core/presentation/widgets/snackbar.dart';
import '../bloc/campaign_bloc.dart';
import '../widgets/campaign_card.dart';
import 'campaign_detail.dart';

class CampaignScreen extends StatelessWidget {
  const CampaignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (hasFocus) {
        if (hasFocus) {
          // Reload when screen comes back into focus
          context.read<CampaignBloc>().add(LoadAllCampaignsEvent());
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          title: const Text(
            'Blood Donation Campaigns',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontSize: 20,
            ),
          ),
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                context.read<CampaignBloc>().add(LoadAllCampaignsEvent());
              },
            ),
          ],
          backgroundColor: const Color(0xFFDD2804),
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: 2,
        ),
        body: const CampaignListView(),
      ),
    );
  }
}

class CampaignListView extends StatelessWidget {
  const CampaignListView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CampaignBloc>().add(LoadAllCampaignsEvent());
    });
    return BlocConsumer<CampaignBloc, CampaignState>(
      listener: (context, state) {
        if (state is CampaignErrorState) {
          showError(context, state.message);
        }
      },
      builder: (context, state) {
        if (state is CampaignLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AllCampaignsLoadedState) {
          final campaigns = state.campaigns;
          if (campaigns.isEmpty) {
            return const Center(child: Text('No campaigns found.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: campaigns.length,
            itemBuilder: (context, index) {
              final campaign = campaigns[index];
              return CampaignCard(
                campaign: campaign,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlocProvider.value(
                      value: context.read<CampaignBloc>(),
                      child: CampaignDetailScreen(id: campaign.id),
                    ),
                  ),
                ),
              );
            },
          );
        }
        return const Center(child: Text('Please wait...'));
      },
    );
  }
}
