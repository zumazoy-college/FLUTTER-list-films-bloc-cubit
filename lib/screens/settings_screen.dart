import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:list_films_v2/bloc/theme_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Внешний вид',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildThemeSwitch(context),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSwitch(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return Card(
          child: SwitchListTile(
            title: const Text('Тёмная тема'),
            subtitle: Text(
              state.isDarkMode
                  ? 'Сейчас включена тёмная тема'
                  : 'Сейчас включена светлая тема',
            ),
            value: state.isDarkMode,
            onChanged: (value) {
              context.read<ThemeBloc>().add(ToggleTheme(value));
            },
          ),
        );
      },
    );
  }
}
