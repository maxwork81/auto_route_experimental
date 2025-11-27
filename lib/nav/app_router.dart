import 'package:auto_route/auto_route.dart';
import 'guards.dart';
import 'auth_bloc.dart';
import 'app_router.gr.dart' as generated;

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  final AuthBloc authBloc;

  AppRouter({required this.authBloc});


  @override
  late final List<AutoRouteGuard> guards = [
    // AutoRouteGuard.simple((resolver, router) {
    //     if (resolver.routeName == generated.GuardingRoute.name) {
    //       return resolver.next();
    //     }

    //     return BlocGuard(authBloc: authBloc).onNavigation(resolver, router);
    //     // if(isAuthenticated || resolver.routeName == LoginRoute.name) {
    //     //   // we continue navigation
    //     //   resolver.next();
    //     // } else {
    //     //   // else we navigate to the Login page so we get authenticated

    //     //   // tip: use resolver.redirectUntil to have the redirected route
    //     //   // automatically removed from the stack when the resolver is completed
    //     //   resolver.redirectUntil(LoginRoute(onResult: (didLogin) => resolver.next(didLogin)));
    //     // }
    //   },
    // ),
    
    BlocGuard(authBloc: authBloc)
  ];

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: PageInfo.emptyShell(generated.LoginRoute.page.name),
          path: '/login',
          // guards: [BlocGuard(authBloc: authBloc)],
          children: [
            AutoRoute(path: '', page: generated.LoginRoute.page),
            AutoRoute(
              page: generated.Verify2FARoute.page,
              path: 'verify-2fa',
            ),
          ]
        ),
        AutoRoute(
          page: generated.DashboardRoute.page,
          path: '/dashboard',
          initial: true,
          guards: [AuthGuard(authBloc: authBloc),
            //  BlocGuard(authBloc: authBloc)
             ],
          children: [
            AutoRoute(
              initial: true,
              page: generated.OverViewRoute.page,
              path: 'overview',
            ),
            AutoRoute(
              // page: generated.SettingRoute.page,
              page: PageInfo.emptyShell(generated.SettingRoute.page.name),
              path: 'settings',
              children: [
                AutoRoute(
                  page: generated.SettingRoute.page,
                  path: '',
                ),
                AutoRoute(
                  page: generated.ChangePasswordRoute.page,
                  path: 'change-password',
                ),
              ]
            ),
            
            
          ],
        ),
        AutoRoute(
          page: generated.GuardingRoute.page,
          path: '/guarding',
        ),
        AutoRoute(
          page: generated.TermRoute.page,
          path: '/term',
        ),
        
      ];
}