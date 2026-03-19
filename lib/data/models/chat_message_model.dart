import 'dart:convert';
import 'package:equatable/equatable.dart';

class ChatMessageModel extends Equatable {
  final String sender;
  final String message;
  final DateTime timestamp;

  const ChatMessageModel({
    required this.sender,
    required this.message,
    required this.timestamp,
  });

  bool get isUser => sender == 'user';

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      sender: json['sender'] as String,
      message: json['message'] as String,
      // timestamp
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'sender': sender,
    'message': message,
    'timestamp': timestamp.toIso8601String(),
  };

  static String encodeList(List<ChatMessageModel> messages) =>
      jsonEncode(messages.map((m) => m.toJson()).toList());

  static List<ChatMessageModel> decodeList(String encoded) {
    final List<dynamic> list = jsonDecode(encoded);
    return list.map((e) => ChatMessageModel.fromJson(e)).toList();
  }

  @override
  List<Object?> get props => [sender, message, timestamp];
}