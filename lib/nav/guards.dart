
import 'package:auto_route/auto_route.dart';
import 'auth_bloc.dart';
import 'app_router.gr.dart' as generated;

class AuthGuard extends AutoRouteGuard {
  final AuthBloc authBloc;

  AuthGuard({required this.authBloc});

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    
    final state = authBloc.state;

    switch (state) {
      case AuthInitial():
      case AuthLoading():
        return;
      case AuthAuthenticatedState():
      case AuthBlockedState():
        resolver.next();
        break;
      // case AuthBlockedState():
      //   router.push(const generated.GuardingRoute());
      case AuthUnauthenticatedState():
        // if (router.current.name == generated.GuardingRoute.name) {
        //   router.replace(const generated.LoginRoute());
        //   // resolver.next(false);
        // } else {
        //   resolver.redirectUntil(const generated.LoginRoute());
        // }
        resolver.redirectUntil(const generated.LoginRoute());
        break;
    }
  }
}


class BlocGuard extends AutoRouteGuard {
  final AuthBloc authBloc;

  BlocGuard({required this.authBloc});

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    
    /// [Note] Do not apply to this GuardingRoute
    if (resolver.routeName == generated.GuardingRoute.name) {
      return resolver.next();
    }
    
    final state = authBloc.state;

    switch (state) {
      case AuthInitial():
      case AuthLoading():
      case AuthAuthenticatedState():
      case AuthUnauthenticatedState():
        resolver.next();
        break;
      case AuthBlockedState():
        // router.replaceAll([const generated.GuardingRoute()]);
        // resolver.next(false);
        resolver.redirectUntil(const generated.GuardingRoute());
        break;
    }
  }
}

