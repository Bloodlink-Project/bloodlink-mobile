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
      : _baseUrl = '$apiBaseUrl/appointment';

  @override
  Future<List<AppointmentModel>> getAppointments() async {
    final response = await client.get('$_baseUrl/get_all_appointments');

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final rawList = decoded['items'];
      if (rawList == null || rawList is! List) {
        throw Exception('Expected a list but got: $rawList');
      }

      return rawList.map((e) => AppointmentModel.fromJson(e)).toList();
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<AppointmentModel> getAppointmentById(String id) async {
    final response = await client.get('$_baseUrl/get_appointment/$id');
    print('Response status: ${response.statusCode}, body: ${response.body}');
    if (response.statusCode == 200) {
      return AppointmentModel.fromJson(jsonDecode(response.body));
    } else {
      throw ServerException(message: response.body);
    }
  }

  @override
  Future<AppointmentModel> updateAppointment(
      AppointmentModel appointment) async {
    final response = await client.patch(
      '$_baseUrl/update_appointment/${appointment.id}',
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
    final response = await client.delete('$_baseUrl/delete_appointment/$id');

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
