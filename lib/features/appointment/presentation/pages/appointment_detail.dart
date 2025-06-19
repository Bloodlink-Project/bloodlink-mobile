import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/presentation/widgets/bottom_nav_bar.dart';
import '../bloc/appointment_bloc.dart';
import 'appointment_form.dart';

class AppointmentDetailScreen extends StatelessWidget {
  final String id;

  const AppointmentDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    context.read<AppointmentBloc>().add(GetSingleAppointmentEvent(this.id));
    return BlocBuilder<AppointmentBloc, AppointmentState>(
      builder: (context, state) {
        if (state is AppointmentLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SingleAppointmentLoadedState) {
          final appointment = state.appointment;
          return Scaffold(
            bottomNavigationBar: BottomNavBar(currentIndex: 1),
            appBar: AppBar(
              title: const Text('Appointment Details'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          AppointmentFormScreen(appointment: appointment),
                    ),
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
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
                            'Appointment Summary',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          const SizedBox(height: 8),
                          const Divider(),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Icon(Icons.calendar_month,
                                  color:
                                      Theme.of(context).colorScheme.secondary),
                              const SizedBox(width: 12),
                              Text(
                                DateFormat.yMMMMd()
                                    .add_jm()
                                    .format(appointment.scheduledTime),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                          // Location
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(Icons.location_on,
                                  color:
                                      Theme.of(context).colorScheme.secondary),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  // appointment.collectionCenterId,
                                  "National Blood Bank",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Details Card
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
                            'Notes',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          const Divider(),
                          const SizedBox(height: 12),
                          Text(
                            (appointment.notes != null &&
                                    appointment.notes!.isNotEmpty)
                                ? appointment.notes!
                                : 'No additional notes',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.edit),
                          label: const Text('Edit Appointment'),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AppointmentFormScreen(
                                  appointment: appointment),
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: FilledButton.icon(
                          icon: const Icon(Icons.delete),
                          label: const Text('Cancel'),
                          onPressed: () {
                            context
                                .read<AppointmentBloc>()
                                .add(DeleteAppointmentEvent(appointment.id));
                            Navigator.pop(context);
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.red.shade400,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        } else if (state is AppointmentErrorState) {
          return Center(child: Text('Error: ${state.message}'));
        }
        return const Center(child: Text('Loading appointment...'));
      },
    );
  }
}
