import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';

import '../../features/menu/data/datasources/hadiah_remote_data_source.dart';
import '../../features/menu/data/repositories/hadiah_repository_impl.dart';
import '../../features/menu/domain/repositories/hadiah_repository.dart';
import '../../features/menu/presentation/cubit_total_hadiah/total_hadiah_cubit.dart';
import '../../features/menu/presentation/hadiah_cubit/hadiah_cubit.dart';
import '../services/api_client.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  getIt.registerLazySingleton<Dio>(() {
    return Dio(BaseOptions(baseUrl: dotenv.env['API_BASE_URL']!));
  });
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(dio: getIt<Dio>()));

  getIt.registerLazySingleton<HadiahRemoteDataSource>(
    () => HadiahRemoteDataSourceImpl(apiClient: getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<HadiahRepository>(
    () =>
        HadiahRepositoryImpl(remoteDataSource: getIt<HadiahRemoteDataSource>()),
  );

  getIt.registerFactory<HadiahCubit>(
    () => HadiahCubit(repository: getIt<HadiahRepository>()),
  );

  getIt.registerFactory<TotalHadiahCubit>(
    () => TotalHadiahCubit(repository: getIt<HadiahRepository>()),
  );
}
