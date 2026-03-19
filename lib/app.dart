import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/chat_repository.dart';
import 'data/repositories/suggestion_repository.dart';
import 'data/services/local_storage_service.dart';
import 'presentation/blocs/chat/chat_bloc.dart';
import 'presentation/blocs/history/history_bloc.dart';
import 'presentation/blocs/suggestion/suggestion_bloc.dart';
import 'presentation/screens/home/home_screen.dart';

class SmartAssistantApp extends StatelessWidget {
  final LocalStorageService localStorageService;

  const SmartAssistantApp({super.key, required this.localStorageService});

  @override
  Widget build(BuildContext context) {
    final chatRepository =
    ChatRepository(localStorage: localStorageService);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SuggestionRepository>(
            create: (_) => SuggestionRepository()),
        RepositoryProvider<ChatRepository>(create: (_) => chatRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SuggestionBloc>(
            create: (ctx) => SuggestionBloc(
                repository: ctx.read<SuggestionRepository>()),
          ),
          BlocProvider<ChatBloc>(
            create: (ctx) =>
                ChatBloc(repository: ctx.read<ChatRepository>()),
          ),
          BlocProvider<HistoryBloc>(
            create: (ctx) =>
                HistoryBloc(repository: ctx.read<ChatRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Smart Assistant',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}