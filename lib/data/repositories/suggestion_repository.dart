import '../models/suggestion_model.dart';
import '../models/pagination_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class SuggestionResult {
  final List<SuggestionModel> suggestions;
  final PaginationModel pagination;
  const SuggestionResult({required this.suggestions, required this.pagination});
}

class SuggestionRepository {
  final ApiService _apiService;
  SuggestionRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  Future<SuggestionResult> getSuggestions({int page = 1}) async {
    final data = await _apiService.get(
      ApiConstants.suggestions,
      queryParams: {
        'page': page.toString(),
        'limit': ApiConstants.defaultLimit.toString(),
      },
    );
    final suggestions = (data['data'] as List)
        .map((e) => SuggestionModel.fromJson(e))
        .toList();
    final pagination = PaginationModel.fromJson(data['pagination']);
    return SuggestionResult(suggestions: suggestions, pagination: pagination);
  }
}