// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:prac5/data/device_database.dart' as _i981;
import 'package:prac5/data/devices_repository.dart' as _i333;
import 'package:prac5/pages/home/bloc/devices_bloc.dart' as _i936;
import 'package:prac5/theme/theme_cubit.dart' as _i169;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i169.ThemeCubit>(() => _i169.ThemeCubit());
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
