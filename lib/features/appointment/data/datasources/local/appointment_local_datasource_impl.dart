import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/error/exception.dart';
import '../../models/appointment_model.dart';
import 'appointment_local_datasource.dart';

class AppointmentLocalDatasourceImpl implements AppointmentLocalDatasource {
  final String CACHED_APPOINTMENT = 'CACHED_APPOINTMENT';

  final SharedPreferences sharedPreferences;

  const AppointmentLocalDatasourceImpl({required this.sharedPreferences});

  @override
  Future<void> clear() async {
    await sharedPreferences.clear();
  }

  @override
  Future<AppointmentModel> getAppointment() async {
    final jsonString = sharedPreferences.getString(CACHED_APPOINTMENT);
    if (jsonString != null) {
      return AppointmentModel.fromJson(json.decode(jsonString));
    } else {
      throw CacheException(message: 'No appointment found in cache');
    }
  }

  @override
  Future<void> cacheAppointment(AppointmentModel appointment) async {
    await sharedPreferences.setString(
      CACHED_APPOINTMENT,
      json.encode(appointment.toJson()),
    );
  }
}
