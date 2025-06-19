import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../collection_center/presentation/bloc/collection_center_bloc.dart';
import '../../domain/entities/campaign.dart';

class CampaignCard extends StatelessWidget {
  final Campaign campaign;
  final VoidCallback? onTap;

  const CampaignCard({
    super.key,
    required this.campaign,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (campaign.collectionCenterId != null) {
      context.read<CollectionCenterBloc>().add(
            GetSingleCollectionCenterEvent(campaign.collectionCenterId!),
          );
    }
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      campaign.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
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
              if (campaign.slogan.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  campaign.slogan,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.calendar_month,
                    size: 16,
                    color: const Color(0xFFDD2804),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_formatDate(campaign.startDate)} - ${_formatDate(campaign.endDate)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              if (campaign.collectionCenterId != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: const Color(0xFFDD2804),
                    ),
                    const SizedBox(width: 8),
                    BlocBuilder<CollectionCenterBloc, CollectionCenterState>(
                      builder: (context, state) {
                        if (state is SingleCollectionCenterLoadedState &&
                            state.collectionCenter.id ==
                                campaign.collectionCenterId) {
                          return Expanded(
                            child: Text(
                              state.collectionCenter
                                  .name, // Display the name instead of ID
                              style: Theme.of(context).textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }
                        // Show loading or ID as fallback
                        return Expanded(
                          child: Text(
                            'Loading...',
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMM d, y').format(date);
  }
}
