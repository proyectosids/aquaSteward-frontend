import 'package:flutter/cupertino.dart';

// Transición lateral opaca estilo Cupertino para rutas apiladas.
class AppNavigator extends PageTransitionsBuilder {
  const AppNavigator();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return const CupertinoPageTransitionsBuilder().buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}
