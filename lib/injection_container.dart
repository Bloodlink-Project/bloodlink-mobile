import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/http.dart';
import 'core/network/network_info.dart';
import 'features/appointment/data/data.dart';
import 'features/appointment/domain/domain.dart';
import 'features/appointment/presentation/bloc/appointment_bloc.dart';
import 'features/auth/data/data.dart';
import 'features/auth/domain/domain.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final serviceLocator = GetIt.instance;

Future<void> init() async {
  //! Features
  //! Feature_#1 (Auth) -----------------------------------------------------

  // Bloc
  serviceLocator.registerFactory(() => AuthBloc(
      login: serviceLocator(),
      register: serviceLocator(),
      logout: serviceLocator(),
      getCurrentUser: serviceLocator()));

  // Use cases
  serviceLocator.registerLazySingleton(() => Login(serviceLocator()));
  serviceLocator.registerLazySingleton(() => Register(serviceLocator()));
  serviceLocator.registerLazySingleton(() => Logout(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetCurrentUser(serviceLocator()));

  // Repository
  serviceLocator.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
      client: serviceLocator(),
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
      networkInfo: serviceLocator()));

  // Data
  serviceLocator.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(sharedPreferences: serviceLocator()));
  serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(client: serviceLocator()));

  //! Feature_#2 (Appointment) -----------------------------------------------------
  // Bloc
  serviceLocator.registerFactory(() => AppointmentBloc(
        getAppointment: serviceLocator<GetAppointmentById>(),
        getAllAppointments: serviceLocator<GetAppointments>(),
        createAppointment: serviceLocator<CreateAppointment>(),
        updateAppointment: serviceLocator<UpdateAppointment>(),
        deleteAppointment: serviceLocator<DeleteAppointment>(),
      ));

  // Use cases
  serviceLocator
      .registerLazySingleton(() => GetAppointmentById(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetAppointments(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => CreateAppointment(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => UpdateAppointment(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteAppointment(serviceLocator()));

  // Repository
  serviceLocator.registerLazySingleton<AppointmentRepository>(() =>
      AppointmentRepositoryImpl(
          client: serviceLocator(),
          remoteDataSource: serviceLocator(),
          localDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  // Data
  serviceLocator.registerLazySingleton<AppointmentLocalDatasource>(() =>
      AppointmentLocalDatasourceImpl(sharedPreferences: serviceLocator()));
  serviceLocator.registerLazySingleton<AppointmentRemoteDatasource>(
      () => AppointmentRemoteDatasourceImpl(client: serviceLocator()));

  //! Core ---------------------------------------------------------------------
  serviceLocator.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(serviceLocator()));

  //! External -----------------------------------------------------------------
  final sharedPreferences = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton(() => sharedPreferences);
  serviceLocator
      .registerLazySingleton(() => InternetConnectionChecker.createInstance());
  serviceLocator.registerLazySingleton(() => http.Client());
  serviceLocator.registerLazySingleton(() => HttpClient(
      multipartRequestFactory: multipartRequestFactory,
      client: serviceLocator()));
}
