import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fae_prime_app/core/enums/primary_keys_enum.dart';
import 'package:fae_prime_app/core/shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

part 'themes_and_languages_state.dart';

class ThemesAndLanguagesCubit extends Cubit<ThemesAndLanguagesState> {
  ThemesAndLanguagesCubit() : super(ThemesAndLanguagesState());

  ///========================================> Theme Color
  ColorScheme themeColorScheme(context) => Theme.of(context).colorScheme;

  ///====================================================> Language
  Future<void> setLanguage({required String? languageCode}) async {
    if (languageCode == null) {
      emit(state.copyWith(languageCode: SharedPrefer().getValueFor(PrimaryKeysEnum.languageCode.name)));
    } else {
      SharedPrefer().setLanguageCode(langCode: languageCode).then((value) {
        emit(state.copyWith(languageCode: languageCode));
      });
    }
  }

  ///==================================================>

  Future<void> setThemeIndex({required int? themeIndex}) async {
    if (themeIndex == null) {
      emit(state.copyWith(themeCurrentIndex: SharedPrefer().getValueFor(PrimaryKeysEnum.themeCurrentIndex.name)));
    } else {
      SharedPrefer().setTheme(themeCurrentIndex: themeIndex).then((value) {
        emit(state.copyWith(themeCurrentIndex: themeIndex));
      });
    }
  }
}
