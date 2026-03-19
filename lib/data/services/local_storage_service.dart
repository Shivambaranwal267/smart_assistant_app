import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_message_model.dart';
import '../../core/constants/app_constants.dart';

class LocalStorageService {
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Chat History
  Future<void> saveChatHistory(List<ChatMessageModel> messages) async {
    final encoded = ChatMessageModel.encodeList(messages);
    await _prefs.setString(AppConstants.chatHistoryKey, encoded);
  }

  List<ChatMessageModel> getChatHistory() {
    final data = _prefs.getString(AppConstants.chatHistoryKey);
    if (data == null || data.isEmpty) return [];
    try {
      return ChatMessageModel.decodeList(data);
    } catch (_) {
      return [];
    }
  }

  Future<void> clearChatHistory() async {
    await _prefs.remove(AppConstants.chatHistoryKey);
  }

  // Theme
  Future<void> saveThemeMode(bool isDark) async {
    await _prefs.setBool(AppConstants.themeModeKey, isDark);
  }

  bool getThemeMode() {
    return _prefs.getBool(AppConstants.themeModeKey) ?? false;
  }
}