import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:prac5/data/device_database.dart' as _i981;
import 'package:prac5/data/devices_repository.dart' as _i333;
import 'package:prac5/pages/home/bloc/devices_bloc.dart' as _i936;

extension GetItInjectableX on _i174.GetIt {
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i981.AppDatabase>(() => _i981.AppDatabase());
    gh.lazySingleton<_i333.DevicesRepository>(
      () => _i333.DevicesRepository(gh<_i981.AppDatabase>()),
    );
    gh.factory<_i936.DevicesBloc>(
      () => _i936.DevicesBloc(gh<_i333.DevicesRepository>()),
    );
    return this;
  }
}
