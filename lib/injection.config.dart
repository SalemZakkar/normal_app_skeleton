// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_messaging/firebase_messaging.dart' as _i892;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:sports_booking/configuration.dart' as _i1026;
import 'package:sports_booking/features/auth/data/auth_local_source/auth_local_source.dart'
    as _i233;
import 'package:sports_booking/features/auth/presentation/cubit/auth_cubit.dart'
    as _i889;
import 'package:sports_booking/features/core/data/utils/utils/token_interceptor.dart'
    as _i233;
import 'package:sports_booking/features/core/presentation/utils/ext/file_manager.dart'
    as _i886;
import 'package:sports_booking/injectable_module.dart' as _i393;

const String _dev = 'dev';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectableModule = _$InjectableModule();
    gh.factory<_i233.AuthLocalSource>(() => _i233.AuthLocalSource());
    gh.singleton<_i889.AuthCubit>(() => _i889.AuthCubit());
    gh.lazySingleton<_i233.TokenInterceptor>(() => _i233.TokenInterceptor());
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => injectableModule.sharedPref,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => injectableModule.dioInstance);
    gh.lazySingleton<_i974.Logger>(() => injectableModule.logger);
    gh.lazySingleton<_i892.FirebaseMessaging>(
      () => injectableModule.firebaseMessaging(),
    );
    gh.singleton<_i1026.Configuration>(
      () => _i1026.DevConfiguration(),
      registerFor: {_dev},
    );
    gh.singleton<_i886.FileManager>(
      () => _i886.FileManager(gh<_i1026.Configuration>()),
    );
    return this;
  }
}

class _$InjectableModule extends _i393.InjectableModule {}
