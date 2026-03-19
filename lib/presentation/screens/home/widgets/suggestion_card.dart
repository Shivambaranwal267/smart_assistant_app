import 'package:flutter/material.dart';
import '../../../../data/models/suggestion_model.dart';

class SuggestionCard extends StatelessWidget {
  final SuggestionModel suggestion;
  final VoidCallback? onTap;

  const SuggestionCard({super.key, required this.suggestion, this.onTap});

  static const List<IconData> _icons = [
    Icons.auto_awesome,
    Icons.edit_note,
    Icons.translate,
    Icons.summarize,
    Icons.code,
    Icons.search,
    Icons.lightbulb_outline,
    Icons.chat_bubble_outline,
  ];

  @override
  Widget build(BuildContext context) {
    final icon = _icons[suggestion.id % _icons.length];
    final color = Theme.of(context).colorScheme.primary;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      suggestion.title,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      suggestion.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}