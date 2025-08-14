import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sports_booking/features/home/presentation/page/home_page.dart';
import 'package:sports_booking/routing/observer_utils.dart';
import 'package:sports_booking/routing/route_info.dart';
import 'package:sports_booking/routing/routes.dart';
import 'package:sports_booking/themes/app_theme.dart';

import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/core/presentation/page/splash_page.dart';
import 'generated/translation/translations.dart';
import 'injection.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((e) {
      getIt<AuthCubit>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => getIt<AuthCubit>())],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              goRouterConfig.go(HomePage.path);
            },
          ),
        ],
        child: MaterialApp.router(
          localizationsDelegates: Translations.localizationsDelegates,
          supportedLocales: Translations.supportedLocales,
          theme: context.theme,
          debugShowCheckedModeBanner: false,
          routerConfig: goRouterConfig,
          builder: (context, child) {
            return Builder(
              builder: (context) {
                if (child == null) {
                  return const SizedBox();
                }
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: SafeArea(
                    top: false,
                    left: false,
                    right: false,
                    child: child,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter goRouterConfig = GoRouter(
  observers: [ObserverUtils.routeObserver],
  initialLocation: SplashPage.path,
  navigatorKey: _rootNavigatorKey,
  routes: _getRoutes(Routes.I.routes),
);

List<RouteBase> _getRoutes(List<RouteInfo>? routes) => (routes ?? []).map((
  subRoute,
) {
  if (subRoute.type == RouteType.shell) {
    return ShellRoute(
      builder: (context, state, child) =>
          subRoute.builder(context, state, child),
      routes: _getRoutes(subRoute.routes),
    );
  }
  return GoRoute(
    parentNavigatorKey: subRoute.useRootNavigator ? _rootNavigatorKey : null,
    path: subRoute.path!,
    name: subRoute.name ?? subRoute.path,
    builder: (context, state) => subRoute.builder(context, state, null),
    routes: _getRoutes(subRoute.routes),
    // pageBuilder: tabRoutes.contains(subRoute.path)
    //     ? (context, state) =>
    //     NoTransitionPage(child: subRoute.builder(context, state, null))
    //     : null,
  );
}).toList();
