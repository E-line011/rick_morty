import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'core/di/injection_container.dart' as di;
import 'core/router/app_router.dart';
import 'modules/characters/presentation/bloc/characters_bloc.dart';
import 'modules/characters/presentation/bloc/characters_event.dart';
import 'modules/characters/presentation/providers/favorites_provider.dart';
import 'modules/characters/presentation/providers/theme_provider.dart';

final injectionContainer = di.getIt;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await di.InjectionContainer.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = injectionContainer.get<ThemeProvider>();
    final router = AppRouter.getRouter();
    
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<FavoritesProvider>.value(
          value: injectionContainer.get<FavoritesProvider>(),
        ),
      ],
      child: BlocProvider<CharactersBloc>(
        create: (context) => injectionContainer.get<CharactersBloc>()..add(const LoadCharactersEvent()),
        child: _MaterialAppWithTheme(router: router),
      ),
    );
  }
}

class _MaterialAppWithTheme extends StatelessWidget {
  final GoRouter router;

  const _MaterialAppWithTheme({required this.router});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp.router(
          title: 'Рик и Морти',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.green,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.green,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          themeMode: themeProvider.themeMode,
          routerConfig: router,
        );
      },
    );
  }
}
