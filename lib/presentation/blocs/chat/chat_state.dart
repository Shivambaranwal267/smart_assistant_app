import 'package:equatable/equatable.dart';
import '../../../data/models/chat_message_model.dart';

abstract class ChatState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoaded extends ChatState {
  final List<ChatMessageModel> messages;
  final bool isSending;

  ChatLoaded({required this.messages, this.isSending = false});

  ChatLoaded copyWith({List<ChatMessageModel>? messages, bool? isSending}) {
    return ChatLoaded(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
    );
  }

  @override
  List<Object?> get props => [messages, isSending];
}

class ChatError extends ChatState {
  final String message;
  final List<ChatMessageModel> previousMessages;
  ChatError(this.message, this.previousMessages);
  @override
  List<Object?> get props => [message, previousMessages];
}