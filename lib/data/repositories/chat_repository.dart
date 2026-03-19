import '../models/chat_message_model.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import '../../core/constants/api_constants.dart';

class ChatRepository {
  final ApiService _apiService;
  final LocalStorageService _localStorage;

  ChatRepository({
    ApiService? apiService,
    required LocalStorageService localStorage,
  })  : _apiService = apiService ?? ApiService(),
        _localStorage = localStorage;

  Future<String> sendMessage(String message) async {
    final data = await _apiService.post(ApiConstants.chat, {'message': message});
    return data['reply'] as String;
  }

  Future<List<ChatMessageModel>> getChatHistory() async {
    // Try API first, fallback to local
    try {
      final data = await _apiService.get(ApiConstants.chatHistory);
      final messages = (data['data'] as List)
          .map((e) => ChatMessageModel.fromJson(e))
          .toList();
      return messages;
    } catch (_) {
      return _localStorage.getChatHistory();
    }
  }

  List<ChatMessageModel> getLocalHistory() => _localStorage.getChatHistory();

  Future<void> saveMessagesLocally(List<ChatMessageModel> messages) async {
    await _localStorage.saveChatHistory(messages);
  }

  Future<void> clearHistory() async {
    await _localStorage.clearChatHistory();
  }
}