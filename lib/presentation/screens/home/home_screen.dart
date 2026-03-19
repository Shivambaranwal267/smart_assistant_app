import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../blocs/suggestion/suggestion_bloc.dart';
import '../../blocs/suggestion/suggestion_event.dart';
import '../../blocs/suggestion/suggestion_state.dart';
import '../../widgets/error_widget.dart';
import 'widgets/suggestion_card.dart';
import '../chat/chat_screen.dart';
import '../history/history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<SuggestionBloc>().add(FetchSuggestions());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<SuggestionBloc>().add(LoadNextPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Assistant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Chat History',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
        ],
      ),
      body: BlocBuilder<SuggestionBloc, SuggestionState>(
        builder: (context, state) {
          if (state is SuggestionLoading) return _buildShimmer();
          if (state is SuggestionError) {
            return AppErrorWidget(
              message: state.message,
              onRetry: () =>
                  context.read<SuggestionBloc>().add(FetchSuggestions()),
            );
          }
          if (state is SuggestionLoaded || state is SuggestionLoadingMore) {
            final suggestions = state is SuggestionLoaded
                ? state.suggestions
                : (state as SuggestionLoadingMore).suggestions;
            final pagination = state is SuggestionLoaded
                ? state.pagination
                : (state as SuggestionLoadingMore).pagination;
            final isLoadingMore = state is SuggestionLoadingMore;

            return RefreshIndicator(
              onRefresh: () async {
                context.read<SuggestionBloc>().add(RefreshSuggestions());
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.only(top: 8, bottom: 80),
                itemCount: suggestions.length + (isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == suggestions.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return SuggestionCard(
                    suggestion: suggestions[index],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                            initialMessage: suggestions[index].title),
                      ),
                    ),
                  );
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChatScreen()),
        ),
        icon: const Icon(Icons.chat),
        label: const Text('Chat'),
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: ListView.builder(
        itemCount: 8,
        padding: const EdgeInsets.all(8),
        itemBuilder: (_, __) => Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SizedBox(height: 80),
        ),
      ),
    );
  }
}