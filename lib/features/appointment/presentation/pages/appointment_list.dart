import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection_container.dart';
import '../../domain/domain.dart';
import '../../domain/entities/appointment.dart';
import '../bloc/appointment_bloc.dart';
import '../widgets/appointment_card.dart';
import 'appointment_detail.dart';
import 'appointment_form.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments Scheduled'),
      ),
      body: BlocProvider(
        create: (context) => AppointmentBloc(
          getAppointment: serviceLocator<GetAppointmentById>(),
          getAllAppointments: serviceLocator<GetAppointments>(),
          createAppointment: serviceLocator<CreateAppointment>(),
          updateAppointment: serviceLocator<UpdateAppointment>(),
          deleteAppointment: serviceLocator<DeleteAppointment>(),
        )..add(LoadAllAppointmentsEvent()),
        child: AppointmentListView(),
      ),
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
  AppointmentListView({super.key});

  // dummy data
  final List<Appointment> appointments = [
    Appointment(
      id: '1',
      donorId: '1',
      scheduledDate: DateTime.now(),
      notes: 'Blood donation at 10 AM',
    ),
    Appointment(
      id: '2',
      donorId: '1',
      scheduledDate: DateTime.now().add(const Duration(days: 1)),
      notes: 'Blood donation at 11 AM',
    ),
    Appointment(
      id: '3',
      donorId: '2',
      scheduledDate: DateTime.now().add(const Duration(days: 2)),
      notes: 'Blood donation at 12 PM',
    ),
    Appointment(
      id: '4',
      donorId: '2',
      scheduledDate: DateTime.now().add(const Duration(days: 3)),
      notes: 'Blood donation at 1 PM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppointmentBloc, AppointmentState>(
      builder: (context, state) {
        // if (state is AppointmentLoadingState) {
        //   return const Center(child: CircularProgressIndicator());
        // } else if (state is AllAppointmentsLoadedState) {
        //   final appointments = state.appointments;
        //   if (appointments.isEmpty) {
        //     return const Center(child: Text('No appointments found.'));
        //   }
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
        // } else if (state is AppointmentErrorState) {
        //   return Center(child: Text('Error: ${state.message}'));
        // }
        // return const Center(child: Text('Please wait...'));
      },
    );
  }
}
