import 'package:equatable/equatable.dart';
import '../../../data/models/chat_message_model.dart';

abstract class HistoryState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HistoryInitial extends HistoryState {}
class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<ChatMessageModel> messages;
  HistoryLoaded(this.messages);
  @override
  List<Object?> get props => [messages];
}

class HistoryError extends HistoryState {
  final String message;
  HistoryError(this.message);
  @override
  List<Object?> get props => [message];
}