import 'package:equatable/equatable.dart';

abstract class SuggestionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchSuggestions extends SuggestionEvent {
  final int page;
  FetchSuggestions({this.page = 1});
  @override
  List<Object?> get props => [page];
}

class LoadNextPage extends SuggestionEvent {}
class RefreshSuggestions extends SuggestionEvent {}