import 'package:auto_route/auto_route.dart';
import 'package:feasibility/nav/app_router.gr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_bloc.dart';

@RoutePage(name: 'SettingRoute')
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Column(
          children: [
            Text('Settings Page'),
            ElevatedButton(
              onPressed: () {
                context.read<AuthBloc>().add(AuthUnauthenticated());
              },
              child: const Text('Unauthenticated'),
            ),
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: () {
                context.pushRoute(ChangePasswordRoute());
              },
              child: const Text('Change password'),
            ),
            SizedBox(height: 30,),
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