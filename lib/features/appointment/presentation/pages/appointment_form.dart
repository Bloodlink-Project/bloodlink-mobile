import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/routes/app_routes.dart';
import '../../../../core/presentation/widgets/bottom_nav_bar.dart';
import '../../../../core/presentation/widgets/snackbar.dart';

import '../../../auth/presentation/widgets/gradient_button.dart';
import '../../../collection_center/domain/entities/collection_center.dart';
import '../../../collection_center/presentation/bloc/collection_center_bloc.dart';
import '../../domain/entities/appointment.dart';
import '../bloc/appointment_bloc.dart';
import '../widgets/text_field.dart';

class AppointmentFormScreen extends StatefulWidget {
  final Appointment? appointment;
  final CollectionCenter? center;

  const AppointmentFormScreen({super.key, this.appointment, this.center});

  @override
  _AppointmentFormScreenState createState() => _AppointmentFormScreenState();
}

class _AppointmentFormScreenState extends State<AppointmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _notesController;

  late DateTime? _selectedDate;
  CollectionCenter? _selectedCenter;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.appointment?.scheduledTime;
    _notesController = TextEditingController(text: widget.appointment?.notes);
    _selectedCenter = widget.center;
    context.read<CollectionCenterBloc>().add(LoadAllCollectionCentersEvent());
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppointmentBloc, AppointmentState>(
      listener: (context, state) {
        if (state is AllAppointmentsLoadedState) {
          // showInfo(context, 'Scheduled appointments loaded successfully');
        } else if (state is AppointmentErrorState) {
          showError(context, state.message);
        } else if (state is AppointmentDeletedState) {
          showInfo(context, 'Appointment deleted successfully');
          context.read<AppointmentBloc>().add(LoadAllAppointmentsEvent());
          context.pop();
        } else if (state is AppointmentAddedState) {
          showSuccess(context, 'Appointment created successfully');
          context.read<AppointmentBloc>().add(LoadAllAppointmentsEvent());
          context.pop();
        } else if (state is AppointmentUpdatedState) {
          showSuccess(context, 'Appointment updated successfully');
          context.read<AppointmentBloc>().add(LoadAllAppointmentsEvent());
          context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Schedule Appointment',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontSize: 20,
            ),
          ),
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color(0xFFDD2804),
        ),
        bottomNavigationBar: BottomNavBar(currentIndex: 1),
        body: Container(
          height: 690.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFE0E5FB), Color(0xFFFFFFFF), Color(0xFFFFDAEF)],
              stops: [0.0, 0.6, 1],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16.h),
                      // Row(
                      //   children: [
                      //     Text(
                      //       'Already Fill the Appointment Form?',
                      //       style: TextStyle(
                      //         fontSize: 14.sp,
                      //         color: Colors.grey.shade700,
                      //       ),
                      //     ),
                      //     TextButton(
                      //       onPressed: () {
                      //         context.pushNamed(Routes.appointments);
                      //       },
                      //       child: Text(
                      //         'Click Here',
                      //         style: TextStyle(
                      //           fontSize: 14.sp,
                      //           color: Theme.of(context).colorScheme.primary,
                      //           fontWeight: FontWeight.w500,
                      //         ),
                      //       ),
                      //     )
                      //   ],
                      // ),
                      SizedBox(height: 24.h),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Donation Center',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              )),
                          SizedBox(height: 8.h),
                          BlocBuilder<CollectionCenterBloc,
                              CollectionCenterState>(
                            builder: (context, state) {
                              if (state is CollectionCenterLoadingState) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              } else if (state
                                  is AllCollectionCentersLoadedState) {
                                if (state.collectionCenters.isEmpty) {
                                  return Text(
                                    'No donation centers available',
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 14.sp,
                                    ),
                                  );
                                }

                                _selectedCenter = widget.center ??
                                    state.collectionCenters.first;

                                return DropdownButtonFormField<
                                    CollectionCenter>(
                                  value: _selectedCenter,
                                  items: state.collectionCenters
                                      .map((center) => DropdownMenuItem(
                                            value: center,
                                            child: Text(center.name),
                                          ))
                                      .toList(),
                                  onChanged: (newValue) {
                                    setState(() {
                                      _selectedCenter = newValue;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    labelText: 'Select donation center',
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                  ),
                                  validator: (value) => value == null
                                      ? 'Please select a donation center'
                                      : null,
                                );
                              } else if (state
                                  is CollectionCentersSearchState) {
                                if (state.collectionCenters.isEmpty) {
                                  return Text(
                                    'No donation centers available',
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 14.sp,
                                    ),
                                  );
                                }

                                _selectedCenter = widget.center ??
                                    state.collectionCenters.first;

                                return DropdownButtonFormField<
                                    CollectionCenter>(
                                  value: _selectedCenter,
                                  items: state.collectionCenters
                                      .map((center) => DropdownMenuItem(
                                            value: center,
                                            child: Text(center.name),
                                          ))
                                      .toList(),
                                  onChanged: (newValue) {
                                    setState(() {
                                      _selectedCenter = newValue;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    labelText: 'Select donation center',
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                  ),
                                  validator: (value) => value == null
                                      ? 'Please select a donation center'
                                      : null,
                                );
                              } else if (state is CollectionCenterErrorState) {
                                return Text(
                                  'Error loading centers: ${state.message}',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 14.sp,
                                  ),
                                );
                              }

                              return SizedBox.shrink();
                            },
                          )
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Additional Notes',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                )),
                            SizedBox(height: 8.h),
                            BuildTextField(
                              controller: _notesController,
                              label: 'Notes',
                              maxLines: 3,
                              validator: (value) =>
                                  value == null || value.isEmpty
                                      ? 'Please enter any notes'
                                      : null,
                            ),
                          ]),
                      SizedBox(height: 16.h),
                      Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Scheduled Date',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                )),
                            SizedBox(height: 8.h),
                            GestureDetector(
                              onTap: () => _selectDate(context),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 16.h),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.grey.shade400),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _selectedDate == null
                                          ? 'Date'
                                          : _selectedDate!
                                              .toString()
                                              .substring(0, 10),
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: _selectedDate == null
                                            ? Colors.grey
                                            : Colors.black,
                                      ),
                                    ),
                                    Icon(Icons.calendar_today,
                                        size: 20.sp,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary),
                                  ],
                                ),
                              ),
                            ),
                          ]),
                      SizedBox(height: 32.h),
                      BlocListener<AppointmentBloc, AppointmentState>(
                        listener: (context, state) {
                          if (!mounted) return;

                          if (state is AppointmentAddedState) {
                            context
                                .read<AppointmentBloc>()
                                .add(LoadAllAppointmentsEvent());
                          } else if (state is AppointmentUpdatedState) {
                            context
                                .read<AppointmentBloc>()
                                .add(LoadAllAppointmentsEvent());
                          } else if (state is AppointmentErrorState) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Error: ${state.message}')),
                            );
                          }
                        },
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate() &&
                                  _selectedCenter != null) {
                                final appointment = Appointment(
                                  id: widget.appointment?.id ??
                                      DateTime.now().toString(),
                                  scheduledTime: _selectedDate!,
                                  donorId: '',
                                  notes: _notesController.text,
                                  collectionCenterId: _selectedCenter?.id ??
                                      widget.appointment?.collectionCenterId ??
                                      '',
                                );

                                if (widget.appointment == null) {
                                  context.read<AppointmentBloc>().add(
                                      AddAppointmentEvent(
                                          appointment: appointment));
                                } else {
                                  context.read<AppointmentBloc>().add(
                                      UpdateAppointmentEvent(
                                          appointment: appointment));
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFDD2804),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: Text(
                              widget.appointment == null
                                  ? 'Schedule Appointment'
                                  : 'Update Appointment',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
