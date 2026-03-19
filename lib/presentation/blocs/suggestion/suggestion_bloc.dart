import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/suggestion_repository.dart';
import '../../../data/models/suggestion_model.dart';
import 'suggestion_event.dart';
import 'suggestion_state.dart';

class SuggestionBloc extends Bloc<SuggestionEvent, SuggestionState> {
  final SuggestionRepository _repository;
  int _currentPage = 1;
  final List<SuggestionModel> _allSuggestions = [];

  SuggestionBloc({required SuggestionRepository repository})
      : _repository = repository,
        super(SuggestionInitial()) {
    on<FetchSuggestions>(_onFetch);
    on<LoadNextPage>(_onLoadNext);
    on<RefreshSuggestions>(_onRefresh);
  }

  Future<void> _onFetch(
      FetchSuggestions event, Emitter<SuggestionState> emit) async {
    emit(SuggestionLoading());
    _allSuggestions.clear();
    _currentPage = 1;
    try {
      final result = await _repository.getSuggestions(page: 1);
      _allSuggestions.addAll(result.suggestions);
      emit(SuggestionLoaded(List.from(_allSuggestions), result.pagination));
    } catch (e) {
      emit(SuggestionError(e.toString()));
    }
  }

  Future<void> _onLoadNext(
      LoadNextPage event, Emitter<SuggestionState> emit) async {
    final current = state;
    if (current is SuggestionLoaded && current.pagination.hasNext) {
      emit(SuggestionLoadingMore(_allSuggestions, current.pagination));
      try {
        _currentPage++;
        final result =
        await _repository.getSuggestions(page: _currentPage);
        _allSuggestions.addAll(result.suggestions);
        emit(SuggestionLoaded(List.from(_allSuggestions), result.pagination));
      } catch (e) {
        emit(SuggestionError(e.toString()));
      }
    }
  }

  Future<void> _onRefresh(
      RefreshSuggestions event, Emitter<SuggestionState> emit) async {
    add(FetchSuggestions());
  }
}