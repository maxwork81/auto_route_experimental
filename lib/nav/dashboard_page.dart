import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'app_router.gr.dart' as generated;

@RoutePage(name: 'DashboardRoute')
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  final GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
  // final ValueNotifier<int> _idx = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
        scaffoldKey: key,
        // homeIndex: 0,
        inheritNavigatorObservers: true,
        routes: [
          generated.OverViewRoute(),
          generated.SettingRoute(),
        ],
        bottomNavigationBuilder: (context, tabsRouter) {
          // print('_idx.value : ${_idx.value} | ${tabsRouter.activeIndex}');
          // WidgetsBinding.instance.addPostFrameCallback((_) {
          //   if (_idx.value != tabsRouter.activeIndex) {
          //     tabsRouter.setActiveIndex(_idx.value);
          //   }
          // });
          return BottomNavigationBar(
            currentIndex: tabsRouter.activeIndex,
            onTap: (i) {
              // _idx.value = i;
              tabsRouter.setActiveIndex(i);
            },
            items: const [
              BottomNavigationBarItem(
                label: 'Overview',
                icon: Icon(Icons.home),
              ),
              BottomNavigationBarItem(
                label: 'Settings',
                icon: Icon(Icons.settings),
              ),
            ],
          );
        },
      );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}



























// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/material.dart';
// import 'app_router.gr.dart' as generated;

// @RoutePage(name: 'DashboardRoute')
// class DashboardPage extends StatefulWidget {
//   const DashboardPage({super.key});

//   @override
//   State<DashboardPage> createState() => _DashboardPageState();
// }

// class _DashboardPageState extends State<DashboardPage> {

//   final GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
//   final ValueNotifier<int> _idx = ValueNotifier<int>(0);
  

//   @override
//   Widget build(BuildContext context) {
//     print('BUILD : ${_idx.value}');

//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   // final a = AutoRouter.innerRouterOf(context, generated.DashboardRoute.name);
//     //   final a = context.innerRouterOf<TabsRouter>(generated.DashboardRoute.name);
//     //   print('a : ${a?.current.name}');
//     // });
    
//     return AutoTabsScaffold(
//         scaffoldKey: key,
//         homeIndex: 0,
//         routes: [
//           generated.OverViewRoute(),
//           generated.SettingRoute(),
//         ],
//         bottomNavigationBuilder: (context, tabsRouter) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
            
//             final a = AutoTabsRouter.of(context);
//             a.setActiveIndex(_idx.value);
//           });
//           print('tabsRouter.activeIndex : ${tabsRouter.activeIndex} | ${context.tabsRouter.activeIndex} | ${context.tabsRouter.homeIndex} | ${context.tabsRouter.previousIndex}');



//            // === SIMPLE CHECK (the reliable one) ===
//     final currentName = tabsRouter.current.name; // RouteData.name
//     if (currentName == generated.OverViewRoute.name) {
//       debugPrint('Active child: OverviewRoute');
//     } else if (currentName == generated.SettingRoute.name) {
//       debugPrint('Active child: SettingRoute');
//     } else {
//       debugPrint('Active child (deeper): $currentName');
//     }
//           return ValueListenableBuilder(
//             valueListenable: _idx,
//             builder: (context, index, child) {
//               return BottomNavigationBar(
//                 currentIndex: index,
//                 // /tabsRouter.previousIndex ?? 
//                   // tabsRouter.activeIndex,
//                 onTap: (i) {
//                   tabsRouter.setActiveIndex(i);
//                   _idx.value = i;
//                 },
//                 items: const [
//                   BottomNavigationBarItem(
//                     label: 'Overview',
//                     icon: Icon(Icons.home),
//                   ),
//                   BottomNavigationBarItem(
//                     label: 'Settings',
//                     icon: Icon(Icons.settings),
//                   ),
//                 ],
//               );
//             }
//           );
//         },
//       );
//   }
// }

// class MyWidget extends StatelessWidget {
//   const MyWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }