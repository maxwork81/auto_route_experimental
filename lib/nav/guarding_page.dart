import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';

@RoutePage(name: 'GuardingRoute')
class GuardingPage extends StatelessWidget {
  const GuardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guarding')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.read<AuthBloc>().add(AuthUnauthenticated());
          },
          child: const Text('Update AuthBloc to unauthenticated'),
        ),
      ),
    );
  }
}