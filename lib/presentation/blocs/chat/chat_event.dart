import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SendMessage extends ChatEvent {
  final String message;
  SendMessage(this.message);
  @override
  List<Object?> get props => [message];
}

class LoadLocalChat extends ChatEvent {}
class ClearChat extends ChatEvent {}