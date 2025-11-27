
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'chart/bar_error_series.dart';
import 'chart/circle_donut_chart.dart';
import 'nav/app_router.dart';
import 'nav/auth_bloc.dart';
import 'nav/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// [CHART ISSUES]
  // runApp(MaterialApp(
  //   home: Scaffold(
  //     body: SingleChildScrollView(
  //       child: Column(
  //         children: [
  //           SizedBox(
  //             height: 600,
  //             child: ComboChartDemo(),
  //           ),
  //           Container(height: 40, color: Colors.red),
  //           SizedBox(
  //             height: 600,
  //             child: CircleDonutChart(),
  //           ),
  //           Container(height: 40, color: Colors.red),
  //           SizedBox(
  //             height: 600,
  //             child: RadialBarChartExample(),
  //           ),
            
  //         ],
  //       ),
  //     ),
  //   ),
  // ));

  /// [NAVIGATION ISSUES] 
  final authService = AuthService();
  await authService.init();
  final authBloc = AuthBloc(authService);
  final appRouter = AppRouter(authBloc: authBloc);
  
  runApp(MyApp(
    authService: authService,
    authBloc: authBloc,
    appRouter: appRouter,
  ));
}

class MyApp extends StatelessWidget {
  final AuthBloc authBloc;
  final AppRouter appRouter;
  final AuthService authService;

  const MyApp({
    super.key, 
    required this.authService, 
    required this.authBloc, 
    required this.appRouter,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => authBloc,
      child: MaterialApp.router(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        routerConfig: appRouter.config(
          reevaluateListenable: ReevaluateListenable.stream(authBloc.stream),
          navigatorObservers: () => [MyObserver()]
        ),
      ),
    );
  }
}

class MyObserver extends AutoRouterObserver {

  @override
  void didPush(Route route, Route? previousRoute) {
    print('New route pushed: ${route.settings.name}');
  }

 // only override to observer tab routes
  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    print('Tab route visited: ${route.name}');
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    print('Tab route re-visited: ${route.name}');
  }
}