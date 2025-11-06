import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';


final sl = GetIt.instance;

class ServiceLocator {
  Future<void> init() async {
    ///DataSource


    ///Repository

    ///UseCase


    ///Bloc

    ///todo share
    final sharedPreferences = await SharedPreferences.getInstance();
    sl.registerLazySingleton<SharedPreferences>(
          () => sharedPreferences,
    );

  }
}
