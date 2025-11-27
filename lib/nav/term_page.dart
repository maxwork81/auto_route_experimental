import 'package:auto_route/auto_route.dart';
import 'package:feasibility/nav/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage(name: 'TermRoute')
class TermScreen extends StatelessWidget {
  const TermScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Term screen'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Term screen'),
            SizedBox(height: 30,),
            ElevatedButton(
              onPressed: () => context.read<AuthBloc>().add(AuthBlocked()), 
              child: Text('Block')
            )
          ],
        ),
      ),
    );
  }
}