import 'package:fae_prime_app/core/themes_and_language/themes_and_languages_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Widget switchThemeButton() => BlocBuilder<ThemesAndLanguagesCubit, ThemesAndLanguagesState>(
  buildWhen: (previous, current) => previous.themeCurrentIndex != current.themeCurrentIndex,
  builder: (context, state) {
    ThemesAndLanguagesCubit appCubit = BlocProvider.of(context, listen: false);
    return Switch.adaptive(
      activeThumbColor: Colors.deepPurple,
      value: state.themeCurrentIndex == 0,
      onChanged: (value) {
        if (state.themeCurrentIndex == 0) {
          appCubit.setThemeIndex(themeIndex: 1);
        } else {
          appCubit.setThemeIndex(themeIndex: 0);
        }
      },
    );
  },
);
