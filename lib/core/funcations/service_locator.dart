import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../config/app_controller/app_controller_bloc.dart';
import '../constants/secrets.dart';
import '../repository/auth_repository.dart';
import '../repository/categories_repository.dart';
import '../repository/data_sync.dart';
import '../repository/expenses_repository.dart';
import '../repository/profile_repository.dart';
import '../repository/savings_repository.dart';
import '../repository/secure_store.dart';
import '../repository/version_repository.dart';
import 'preference_utils.dart';

final sl = GetIt.instance;

Future<void> initService() async {
  await PreferenceUtils.init();
  await Supabase.initialize(
    url: Secrets.supabaseUrl,
    publishableKey: Secrets.supabaseKey,
    authOptions: FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
      localStorage: SecureSessionStorage(),
      pkceAsyncStorage: const SecurePkceStorage(),
    ),
  );

  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton<PreferenceUtils>(() => PreferenceUtils());
  sl.registerLazySingleton<SecureStore>(() => SecureStore());
  await sl<SecureStore>().load();
  sl.registerLazySingleton<DataSync>(() => DataSync());
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository(sl(), sl()));
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepository(sl(), sl()),
  );
  sl.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepository(sl(), sl()),
  );
  sl.registerLazySingleton<ExpensesRepository>(
    () => ExpensesRepository(sl(), sl()),
  );
  sl.registerLazySingleton<SavingsRepository>(
    () => SavingsRepository(sl(), sl()),
  );
  sl.registerLazySingleton<VersionRepository>(() => VersionRepository(sl()));

  sl.registerLazySingleton<AppControllerBloc>(
    () => AppControllerBloc(sl(), sl(), sl(), sl())..add(const AppStarted()),
  );
}
