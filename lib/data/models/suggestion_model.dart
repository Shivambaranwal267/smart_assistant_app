import 'package:equatable/equatable.dart';

class SuggestionModel extends Equatable {
  final int id;
  final String title;
  final String description;

  const SuggestionModel({
    required this.id,
    required this.title,
    required this.description,
  });

  factory SuggestionModel.fromJson(Map<String, dynamic> json) {
    return SuggestionModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
  };

  @override
  List<Object?> get props => [id, title, description];
}