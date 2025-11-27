import 'package:auto_route/auto_route.dart';
import 'package:feasibility/nav/app_router.gr.dart';
import 'package:flutter/material.dart';

@RoutePage(name: 'LoginRoute')
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.pushRoute(Verify2FARoute());
              },
              child: const Text('Navigate to Verify 2FA'),
            ),
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: () {
                context.pushRoute(TermRoute());
              },
              child: const Text('Term'),
            )
          ],
        ),
      ),
    );
  }
} 