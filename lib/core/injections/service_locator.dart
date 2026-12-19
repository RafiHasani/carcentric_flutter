import 'package:carcentric/core/network_service/dio_interceptor.dart';
import 'package:carcentric/core/network_service/dio_service.dart';
import 'package:carcentric/data/auth_repo_impl.dart';
import 'package:carcentric/data/car_repo_impl.dart';
import 'package:carcentric/data/home_repo_impl.dart';
import 'package:carcentric/data/place_service.dart';
import 'package:carcentric/data/search_repo_impl.dart';
import 'package:carcentric/domain/repositories/auth_repo.dart';
import 'package:carcentric/domain/repositories/car_repo.dart';
import 'package:carcentric/domain/repositories/home_repo.dart';
import 'package:carcentric/domain/repositories/search_repo.dart';
import 'package:carcentric/presentation/blocs/cubits/app_lang_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/auth_cubit.dart';
import 'package:carcentric/presentation/blocs/cubits/network_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ServiceLocator {
  static late final SharedPreferences prefs;
  static late final NetworkStatusCubit networkCubit;
  static late final AppLanguageCubit languageCubit;
  static late final CacheInterceptor cacheInterceptor;
  static late final DioService dioService;
  static late final AuthRepo authRepo;
  static late final CarRepo carRepo;
  static late final HomeRepo homeRepo;
  static late final SearchRepo searchRepo;
  static late final PlaceService placeService;
  static late final AuthCubit authCubit;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();

    networkCubit = NetworkStatusCubit();
    languageCubit = AppLanguageCubit(prefs: prefs);

    // Auth↔Interceptor cycle broken via callback.
    // `authCubit` is assigned later — the closure captures the variable,
    // not the value, so it will resolve correctly when invoked.
    AuthCubit? authCubitRef;

    cacheInterceptor = CacheInterceptor(
      networkCubit: networkCubit,
      onUnauthorized: () => authCubitRef?.logoutStateUpdate(),
      getLanguageCode: () => languageCubit.state.locale.languageCode,
    );

    dioService = DioService(cacheInterceptor: cacheInterceptor);

    authRepo = AuthRepoImpl(dio: dioService);
    carRepo = CarRepoImpl(dio: dioService);
    homeRepo = HomeRepoImpl(dio: dioService);
    searchRepo = SearchRepoImpl(dio: dioService);
    placeService = PlaceService(dio: dioService);

    authCubit = AuthCubit(repo: authRepo, prefs: prefs);
    authCubitRef = authCubit;

    authCubit.getAuthFromLocalStorage();
  }
}
