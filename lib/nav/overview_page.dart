import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_router.gr.dart';
import 'auth_bloc.dart';

@RoutePage(name: 'OverViewRoute')
class OverViewPage extends StatelessWidget {
  const OverViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Overview')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.read<AuthBloc>().add(AuthUnauthenticated());
              },
              child: const Text('Unauthenticated'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<AuthBloc>().add(AuthBlocked());
              },
              child: const Text('Blocked'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                
                // context.innerRouterOf<TabsRouter>('DashboardRoute')!.topMostRouter().navigate(ChangePasswordRoute());
                // final a = AutoTabsRouter.of(context);
                // print('a.current.router: ${a.current.name}');
                // a.current.router.navigate(ChangePasswordRoute());


                // context.router.parent()?.navigate(const ChangePasswordRoute());
                // context.routeData.router.navigate(const ChangePasswordRoute());


                // context.innerRouterOf<StackRouter>(SettingRoute.name)!.navigate(ChangePasswordRoute());
                // context.router.push(ChangePasswordRoute());
                // inside OverviewScreen (use its context)


                // context.tabsRouter.parent.push(ChangePasswordRoute());

                // AutoRouter.of(context).root.push(ChangePasswordRoute());

                //  final dashboardRouter = AutoRouter.of(context).parent;
                //  print('dashboardRouter : ${dashboardRouter.runtimeType}');
                // final d = context.innerRouterOf('DashboardRoute')!.navigate(ChangePasswordRoute());
                AutoTabsRouter.of(context).current.router.navigate(ChangePasswordRoute());
      // dashboardRouter.push(ChangePasswordRoute());

              },
              child: const Text('Change password'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.pushRoute(TermRoute());
              },
              child: const Text('Term'),
            ),
          ],

        ),
      ),
    );
  }
}