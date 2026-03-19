import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/chat_message_model.dart';
import '../../../data/repositories/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository _repository;

  ChatBloc({required ChatRepository repository})
      : _repository = repository,
        super(ChatInitial()) {
    on<LoadLocalChat>(_onLoad);
    on<SendMessage>(_onSend);
    on<ClearChat>(_onClear);
  }

  Future<void> _onLoad(
      LoadLocalChat event, Emitter<ChatState> emit) async {
    final messages = _repository.getLocalHistory();
    emit(ChatLoaded(messages: messages));
  }

  Future<void> _onSend(SendMessage event, Emitter<ChatState> emit) async {
    final current = state;
    final List<ChatMessageModel> currentMessages =
    current is ChatLoaded ? List.from(current.messages) : [];

    final userMsg = ChatMessageModel(
      sender: 'user',
      message: event.message,
      timestamp: DateTime.now(),
    );
    currentMessages.add(userMsg);
    emit(ChatLoaded(messages: List.from(currentMessages), isSending: true));

    try {
      final reply = await _repository.sendMessage(event.message);
      final assistantMsg = ChatMessageModel(
        sender: 'assistant',
        message: reply,
        timestamp: DateTime.now(),
      );
      currentMessages.add(assistantMsg);
      await _repository.saveMessagesLocally(currentMessages);
      emit(ChatLoaded(messages: List.from(currentMessages), isSending: false));
    } catch (e) {
      emit(ChatError(e.toString(), currentMessages));
    }
  }

  Future<void> _onClear(ClearChat event, Emitter<ChatState> emit) async {
    await _repository.clearHistory();
    emit(ChatLoaded(messages: []));
  }
}