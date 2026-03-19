import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_assistant_app/data/models/pagination_model.dart';
import 'package:smart_assistant_app/data/models/suggestion_model.dart';
import 'package:smart_assistant_app/data/repositories/suggestion_repository.dart';
import 'package:smart_assistant_app/presentation/blocs/suggestion/suggestion_bloc.dart';
import 'package:smart_assistant_app/presentation/blocs/suggestion/suggestion_event.dart';
import 'package:smart_assistant_app/presentation/blocs/suggestion/suggestion_state.dart';

class MockSuggestionRepository extends Mock implements SuggestionRepository {}

void main() {
  late MockSuggestionRepository mockRepo;

  setUp(() {
    mockRepo = MockSuggestionRepository();
  });

  final fakePagination = PaginationModel(
    currentPage: 1, totalPages: 5, totalItems: 50,
    limit: 10, hasNext: true, hasPrevious: false,
  );

  final fakeSuggestions = [
    const SuggestionModel(id: 1, title: 'Test', description: 'Desc'),
  ];

  blocTest<SuggestionBloc, SuggestionState>(
    'emits [Loading, Loaded] on successful fetch',
    build: () {
      when(() => mockRepo.getSuggestions(page: 1)).thenAnswer(
            (_) async =>
            SuggestionResult(suggestions: fakeSuggestions, pagination: fakePagination),
      );
      return SuggestionBloc(repository: mockRepo);
    },
    act: (bloc) => bloc.add(FetchSuggestions()),
    expect: () => [
      isA<SuggestionLoading>(),
      isA<SuggestionLoaded>(),
    ],
  );

  blocTest<SuggestionBloc, SuggestionState>(
    'emits [Loading, Error] on failed fetch',
    build: () {
      when(() => mockRepo.getSuggestions(page: 1))
          .thenThrow(Exception('Network error'));
      return SuggestionBloc(repository: mockRepo);
    },
    act: (bloc) => bloc.add(FetchSuggestions()),
    expect: () => [
      isA<SuggestionLoading>(),
      isA<SuggestionError>(),
    ],
  );
}