import 'package:fae_prime_app/app_view.dart';
import 'package:fae_prime_app/features/authentication/model/repo/auth_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatelessWidget {
  final AuthRepo repo;

  const App(this.repo, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        // RepositoryProvider<AuthenticationBloc>(create: (_) => AuthenticationBloc(myUserRepository: userRepository)),
      ],
      child: const AppView(),
    );
  }
}
