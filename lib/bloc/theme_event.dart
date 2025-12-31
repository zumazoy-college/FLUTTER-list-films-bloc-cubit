part of 'theme_bloc.dart';

abstract class ThemeEvent {
  const ThemeEvent();
}

class LoadTheme extends ThemeEvent {}

class ToggleTheme extends ThemeEvent {
  final bool isDarkMode;
  const ToggleTheme(this.isDarkMode);
}
