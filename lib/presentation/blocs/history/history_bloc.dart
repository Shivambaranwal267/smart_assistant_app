import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/chat_repository.dart';
import 'history_event.dart';
import 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final ChatRepository _repository;

  HistoryBloc({required ChatRepository repository})
      : _repository = repository,
        super(HistoryInitial()) {
    on<LoadHistory>(_onLoad);
    on<ClearHistory>(_onClear);
  }

  Future<void> _onLoad(LoadHistory event, Emitter<HistoryState> emit) async {
    emit(HistoryLoading());
    try {
      final messages = await _repository.getChatHistory();
      emit(HistoryLoaded(messages));
    } catch (e) {
      emit(HistoryError(e.toString()));
    }
  }

  Future<void> _onClear(ClearHistory event, Emitter<HistoryState> emit) async {
    await _repository.clearHistory();
    emit(HistoryLoaded([]));
  }
}