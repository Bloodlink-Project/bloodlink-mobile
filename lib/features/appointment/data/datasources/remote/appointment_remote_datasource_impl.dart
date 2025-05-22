import 'dart:convert';
import 'dart:developer';

import '../../../../../core/config.dart';
import '../../../../../core/error/exception.dart';
import '../../../../../core/network/http.dart';
import '../../models/appointment_model.dart';
import 'appointment_remote_datasource.dart';

class AppointmentRemoteDatasourceImpl extends AppointmentRemoteDatasource {
  final HttpClient client;
  final String _baseUrl;

  AppointmentRemoteDatasourceImpl({required this.client})
      : _baseUrl = '$apiBaseUrl/appointments';

  @override
  Future<List<AppointmentModel>> getAppointments() async {
    log('Attempting to fetch appointments from $_baseUrl');
    final response = await client.get(_baseUrl);

    if (response.statusCode == 200) {
      return (jsonDecode(response.body) as List)
          .map((e) => AppointmentModel.fromJson(e))
          .toList();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<AppointmentModel> getAppointmentById(String id) async {
    final response = await client.get('$_baseUrl/$id');

    if (response.statusCode == 200) {
      return AppointmentModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<AppointmentModel> updateAppointment(
      AppointmentModel appointment) async {
    final response = await client.put(
      '$_baseUrl/${appointment.id}',
      appointment.toJson(),
    );

    if (response.statusCode == 200) {
      return AppointmentModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<void> deleteAppointment(String id) async {
    final response = await client.delete('$_baseUrl/$id');

    if (response.statusCode != 200) {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<AppointmentModel> createAppointment(
      AppointmentModel appointment) async {
    final response = await client.post(
      _baseUrl,
      appointment.toJson(),
    );

    if (response.statusCode == 201) {
      return AppointmentModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }
}
