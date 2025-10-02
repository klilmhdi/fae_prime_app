import 'package:fae_prime_app/core/themes_and_language/themes_and_languages_cubit.dart';
import 'package:fae_prime_app/core/utils/strings/strings.dart';
import 'package:fae_prime_app/core/utils/style/style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'generated/l10n.dart';

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [],
      child: BlocBuilder<ThemesAndLanguagesCubit, ThemesAndLanguagesState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: AppStrings.appTitle,
            theme: AppStyle(themeIndex: state.themeCurrentIndex).currentTheme,
            themeMode: ThemeMode.light,
            locale: Locale(state.languageCode),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            // home: BlocBuilder<AuthenticationBloc, AuthenticationState>(
            //   builder: (context, state) {
            //     if (state.status == AuthenticationStatus.authenticated) {
            //       return const Layout();
            //     } else {
            //       return const WelcomeScreen();
            //     }
            //   },
            // ),
          );
        },
      ),
    );
  }
}
