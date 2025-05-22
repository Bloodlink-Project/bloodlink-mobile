import '../../models/appointment_model.dart';

abstract class AppointmentLocalDatasource {
  Future<void> clear();
  Future<AppointmentModel> getAppointment();
  Future<void> cacheAppointment(AppointmentModel appointment);
}
