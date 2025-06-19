import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/http.dart';
import 'core/network/network_info.dart';
import 'features/appointment/data/data.dart';
import 'features/appointment/domain/domain.dart';
import 'features/appointment/presentation/bloc/appointment_bloc.dart';
import 'features/campaign/data/data.dart';
import 'features/campaign/domain/domain.dart';
import 'features/campaign/presentation/bloc/campaign_bloc.dart';
import 'features/auth/data/data.dart';
import 'features/auth/domain/domain.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/collection_center/data/datasources/local/collection_center_local_datasource.dart';
import 'features/collection_center/data/datasources/local/collection_center_local_datasource_impl.dart';
import 'features/collection_center/data/datasources/remote/collection_center_remote_datasource.dart';
import 'features/collection_center/data/datasources/remote/collection_center_remote_datasource_impl.dart';
import 'features/collection_center/data/repositories/collection_center_repository_impl.dart';
import 'features/collection_center/domain/repositories/collection_center_repository.dart';
import 'features/collection_center/domain/usecases/get_collection_center_by_id.dart';
import 'features/collection_center/domain/usecases/get_collection_centers.dart';
import 'features/collection_center/presentation/bloc/collection_center_bloc.dart';
import 'features/transfusions/data/data.dart';
import 'features/transfusions/domain/domain.dart';
import 'features/transfusions/domain/usecases/get_transfusion_by_id.dart';
import 'features/transfusions/presentation/bloc/transfusion_bloc.dart';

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
        getCurrentUser: serviceLocator<GetCurrentUser>(),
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

  //! Feature_#3 (Campaign) -----------------------------------------------------
  // Bloc
  serviceLocator.registerFactory(() => CampaignBloc(
        getCurrentUser: serviceLocator<GetCurrentUser>(),
        getAllCampaigns: serviceLocator<GetCampaigns>(),
        getCampaign: serviceLocator<GetCampaignById>(),
      ));

  // Use cases
  serviceLocator.registerLazySingleton(() => GetCampaigns(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetCampaignById(serviceLocator()));

  // Repository
  serviceLocator.registerLazySingleton<CampaignRepository>(() =>
      CampaignRepositoryImpl(
          client: serviceLocator(),
          remoteDataSource: serviceLocator(),
          localDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  // Data
  serviceLocator.registerLazySingleton<CampaignLocalDatasource>(
      () => CampaignLocalDatasourceImpl(sharedPreferences: serviceLocator()));
  serviceLocator.registerLazySingleton<CampaignRemoteDatasource>(
      () => CampaignRemoteDatasourceImpl(client: serviceLocator()));

  //! Feature_#3 (Transfusion) -----------------------------------------------------
  // Bloc
  serviceLocator.registerFactory(() => TransfusionBloc(
        getCurrentUser: serviceLocator<GetCurrentUser>(),
        getTransfusion: serviceLocator<GetTransfusionById>(),
        getAllTransfusions: serviceLocator<GetTransfusions>(),
      ));

  // Use cases
  serviceLocator
      .registerLazySingleton(() => GetTransfusionById(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetTransfusions(serviceLocator()));

  // Repository
  serviceLocator.registerLazySingleton<TransfusionRepository>(() =>
      TransfusionRepositoryImpl(
          client: serviceLocator(),
          remoteDataSource: serviceLocator(),
          localDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  // Data
  serviceLocator.registerLazySingleton<TransfusionLocalDatasource>(() =>
      TransfusionLocalDatasourceImpl(sharedPreferences: serviceLocator()));
  serviceLocator.registerLazySingleton<TransfusionRemoteDatasource>(
      () => TransfusionRemoteDatasourceImpl(client: serviceLocator()));

  //! Feature_#4 (Collection Center) -----------------------------------------------------
  // Bloc
  serviceLocator.registerFactory(() => CollectionCenterBloc(
        getCurrentUser: serviceLocator<GetCurrentUser>(),
        getCollectionCenter: serviceLocator<GetCollectionCenterById>(),
        getAllCollectionCenters: serviceLocator<GetCollectionCenters>(),
      ));

  // Use cases
  serviceLocator
      .registerLazySingleton(() => GetCollectionCenterById(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetCollectionCenters(serviceLocator()));

  // Repository
  serviceLocator.registerLazySingleton<CollectionCenterRepository>(() =>
      CollectionCenterRepositoryImpl(
          client: serviceLocator(),
          remoteDataSource: serviceLocator(),
          localDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  // Data
  serviceLocator.registerLazySingleton<CollectionCenterLocalDatasource>(() =>
      CollectionCenterLocalDatasourceImpl(sharedPreferences: serviceLocator()));
  serviceLocator.registerLazySingleton<CollectionCenterRemoteDatasource>(
      () => CollectionCenterRemoteDatasourceImpl(client: serviceLocator()));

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
