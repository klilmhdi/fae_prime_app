import 'dart:async';

import 'package:fae_prime_app/app.dart';
import 'package:fae_prime_app/core/bloc_observer.dart';
import 'package:fae_prime_app/core/shared_preferences/shared_preferences.dart';
import 'package:fae_prime_app/features/authentication/view_model/repo/auth_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// init blocs
  Bloc.observer = MyBlocObserver();

  /// init shared preferenced
  await SharedPrefer().initPreferences();

  /// Set system orientation
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  /// Captures errors reported by the Flutter framework.
  FlutterError.onError = (FlutterErrorDetails details) {
    if (kDebugMode) {
      FlutterError.dumpErrorToConsole(details);
    } else {
      Zone.current.handleUncaughtError(details.exception, details.stack!);
    }
  };

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );

  runApp(App(AuthRepository()));
}
