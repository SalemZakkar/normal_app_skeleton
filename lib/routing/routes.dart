import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:sports_booking/features/core/presentation/page/splash_page.dart';
import 'package:sports_booking/features/home/presentation/page/home_page.dart';
import 'package:sports_booking/routing/route_info.dart';

class Routes {
  Routes._();

  static Routes I = Routes._();

  final List<RouteInfo> routes = [
    RouteInfo(
      path: SplashPage.path,
      builder: (context, state, child) => const SplashPage(),
    ),
    RouteInfo(
      path: HomePage.path,
      builder: (context, state, child) => const HomePage(),
    ),
  ];
}

extension R on BuildContext {
  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    String name, {
    required String until,
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? extra,
  }) async {
    while (GoRouter.of(this).state.name != until) {
      GoRouter.of(this).pop();
    }
    return GoRouter.of(this).pushNamed<T>(
      name,
      extra: extra,
      queryParameters: queryParameters,
      pathParameters: pathParameters,
    );
  }
}
