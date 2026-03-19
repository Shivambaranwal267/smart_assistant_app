import 'package:flutter/material.dart';
import '../../../../data/models/chat_message_model.dart';

class HistoryTile extends StatelessWidget {
  final ChatMessageModel message;

  const HistoryTile({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isUser
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.secondary,
        child: Icon(
          isUser ? Icons.person : Icons.smart_toy,
          color: Colors.white,
          size: 18,
        ),
      ),
      title: Text(
        isUser ? 'You' : 'Assistant',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isUser
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.secondary,
          fontSize: 12,
        ),
      ),
      subtitle: Text(
        message.message,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14),
      ),
      trailing: Text(
        '${message.timestamp.hour}:${message.timestamp.minute.toString().padLeft(2, '0')}',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}