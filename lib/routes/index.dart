import 'package:flutter/material.dart';
import 'package:hm_shop/pages/login/index.dart';
import 'package:hm_shop/pages/main/index.dart';

Widget getRouteWidget() {
  return MaterialApp(routes: getRoutes(), initialRoute: '/');
}

Map<String, Widget Function(BuildContext)> getRoutes() {
  return {'/': (context) => MainPage(), '/login': (context) => LoginPege()};
}
