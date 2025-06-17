import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/widgets/snackbar.dart';
import '../../../../injection_container.dart';
import '../../../auth/domain/domain.dart';
import '../../domain/domain.dart';
import '../bloc/appointment_bloc.dart';
import '../widgets/appointment_card.dart';
import 'appointment_form.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments Scheduled'),
      ),
      body: AppointmentListView(),
      floatingActionButton: Builder(
        builder: (context) => FloatingActionButton(
          onPressed: () {
            final bloc = context.read<AppointmentBloc>();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BlocProvider.value(
                  value: bloc,
                  child: AppointmentFormScreen(),
                ),
              ),
            );
          },
          backgroundColor: Theme.of(context).colorScheme.secondary,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class AppointmentListView extends StatelessWidget {
  const AppointmentListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppointmentBloc, AppointmentState>(
      listener: (context, state) {
        if (state is AppointmentErrorState) {
          showError(context, state.message);
        } else if (state is AppointmentDeletedState) {
          showInfo(context, 'Appointment deleted successfully');
          context.read<AppointmentBloc>().add(LoadAllAppointmentsEvent());
        } else if (state is AppointmentAddedState) {
          showSuccess(context, 'Appointment created successfully');
          context.read<AppointmentBloc>().add(LoadAllAppointmentsEvent());
        } else if (state is AppointmentUpdatedState) {
          showSuccess(context, 'Appointment updated successfully');
          context.read<AppointmentBloc>().add(LoadAllAppointmentsEvent());
        }
      },
      builder: (context, state) {
        if (state is AppointmentLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AllAppointmentsLoadedState) {
          final appointments = state.appointments;
          if (appointments.isEmpty) {
            return const Center(child: Text('No appointments found.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: appointments.length,
            itemBuilder: (context, index) {
              final appointment = appointments[index];
              return AppointmentCard(
                appointment: appointment,
              );
            },
          );
        }
        return const Center(child: Text('Please wait...'));
      },
    );
  }
}
