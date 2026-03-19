import 'package:equatable/equatable.dart';
import '../../../data/models/suggestion_model.dart';
import '../../../data/models/pagination_model.dart';

abstract class SuggestionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SuggestionInitial extends SuggestionState {}

class SuggestionLoading extends SuggestionState {}

class SuggestionLoadingMore extends SuggestionState {
  final List<SuggestionModel> suggestions;
  final PaginationModel pagination;
  SuggestionLoadingMore(this.suggestions, this.pagination);
  @override
  List<Object?> get props => [suggestions, pagination];
}

class SuggestionLoaded extends SuggestionState {
  final List<SuggestionModel> suggestions;
  final PaginationModel pagination;
  SuggestionLoaded(this.suggestions, this.pagination);
  @override
  List<Object?> get props => [suggestions, pagination];
}

class SuggestionError extends SuggestionState {
  final String message;
  SuggestionError(this.message);
  @override
  List<Object?> get props => [message];
}