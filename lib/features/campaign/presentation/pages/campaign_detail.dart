import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/presentation/widgets/bottom_nav_bar.dart';
import '../../../../core/presentation/widgets/snackbar.dart';
import '../../../appointment/presentation/bloc/appointment_bloc.dart';
import '../../../appointment/presentation/pages/appointment_form.dart';
import '../../../collection_center/domain/entities/collection_center.dart';
import '../../../collection_center/presentation/bloc/collection_center_bloc.dart';
import '../../domain/entities/campaign.dart';
import '../bloc/campaign_bloc.dart';

class CampaignDetailScreen extends StatelessWidget {
  final String id;

  const CampaignDetailScreen({super.key, required this.id});

  void _navigateToAppointmentForm(
      BuildContext context, Campaign campaign) async {
    context
        .read<CollectionCenterBloc>()
        .add(GetSingleCollectionCenterEvent(campaign.collectionCenterId!));
    // Wait for the state to update
    // await Future.delayed(const Duration(milliseconds: 300));

    final state = context.read<CollectionCenterBloc>().state;
    if (state is SingleCollectionCenterLoadedState) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: context.read<AppointmentBloc>()),
              BlocProvider.value(value: context.read<CollectionCenterBloc>()),
            ],
            child: AppointmentFormScreen(
              center: state.collectionCenter,
            ),
          ),
        ),
      );
    } else {
      showError(context, 'Failed to load collection center details');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Dispatch the event when the screen is first built
    context.read<CampaignBloc>().add(GetSingleCampaignEvent(id));

    return Scaffold(
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Campaign Details',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFFDD2804),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<CampaignBloc>().add(GetSingleCampaignEvent(id));
            },
          ),
        ],
      ),
      body: BlocBuilder<CampaignBloc, CampaignState>(
        builder: (context, state) {
          if (state is CampaignLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SingleCampaignLoadedState) {
            final campaign = state.campaign;
            return _buildCampaignDetails(context, campaign);
          } else if (state is CampaignErrorState) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Loading campaign details...'));
        },
      ),
    );
  }

  Widget _buildCampaignDetails(BuildContext context, Campaign campaign) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    campaign.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFDD2804),
                        ),
                  ),
                  if (campaign.slogan.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      campaign.slogan,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                  const SizedBox(height: 8),
                  const Divider(),
                  const SizedBox(height: 16),
                  // Date Range
                  Row(
                    children: [
                      Icon(Icons.calendar_month,
                          color: const Color(0xFFDD2804)),
                      const SizedBox(width: 12),
                      Text(
                        '${DateFormat.yMMMMd().format(campaign.startDate)} - ${DateFormat.yMMMMd().format(campaign.endDate)}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  // Collection Center
                  if (campaign.collectionCenterId != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: const Color(0xFFDD2804)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            // show collection center name if available
                            campaign.collectionCenterId!,
                            style: Theme.of(context).textTheme.bodyLarge,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  // Status
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: const Color(0xFFDD2804)),
                      const SizedBox(width: 12),
                      Chip(
                        label: Text(
                          campaign.isActive ? 'Active' : 'Inactive',
                          style: TextStyle(
                            color: campaign.isActive
                                ? Colors.green.shade800
                                : Colors.red.shade800,
                          ),
                        ),
                        backgroundColor: campaign.isActive
                            ? Colors.green.shade100
                            : Colors.red.shade100,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Dates Card
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Campaign Timeline',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Divider(),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    context,
                    'Created At',
                    DateFormat.yMMMMd().add_jm().format(campaign.createdAt),
                  ),
                  const SizedBox(height: 8),
                  _buildDetailRow(
                    context,
                    'Last Updated',
                    DateFormat.yMMMMd().add_jm().format(campaign.updatedAt),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Add this new button at the bottom
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (campaign.collectionCenterId != null) {
                  _navigateToAppointmentForm(context, campaign);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDD2804),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Schedule an Appointment',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '$label:',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
