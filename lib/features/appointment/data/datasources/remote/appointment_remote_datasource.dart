import '../../models/appointment_model.dart';

abstract class AppointmentRemoteDatasource {
  Future<List<AppointmentModel>> getAppointments(String donorId);
  Future<AppointmentModel> getAppointmentById(String id);
  Future<AppointmentModel> createAppointment(AppointmentModel appointment);
  Future<AppointmentModel> updateAppointment(AppointmentModel appointment);
  Future<void> deleteAppointment(String id);
}
