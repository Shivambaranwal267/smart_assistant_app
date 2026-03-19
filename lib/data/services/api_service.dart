import 'dart:math';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);
  @override
  String toString() => message;
}

class ApiService {
  Future<void> _delay() =>
      Future.delayed(const Duration(milliseconds: 800));

  Future<Map<String, dynamic>> get(String path,
      {Map<String, String>? queryParams}) async {
    await _delay();

    if (path.contains('/suggestions')) {
      final page = int.tryParse(queryParams?['page'] ?? '1') ?? 1;
      return _getSuggestions(page);
    }

    if (path.contains('/chat/history')) {
      return _getChatHistory();
    }

    throw const ApiException('Unknown endpoint');
  }

  Future<Map<String, dynamic>> post(
      String path, Map<String, dynamic> body) async {
    await _delay();

    if (path.contains('/chat')) {
      return _sendChat(body['message'] ?? '');
    }

    throw const ApiException('Unknown endpoint');
  }

  // ─── Dummy Data matching assignment spec exactly ──────

  Map<String, dynamic> _getSuggestions(int page) {
    final allSuggestions = [
      {'id': 1,  'title': 'Summarize my notes',      'description': 'Get a concise summary of your text'},
      {'id': 2,  'title': 'Generate email reply',     'description': 'Create a professional email response'},
      {'id': 3,  'title': 'Translate text',           'description': 'Translate content to any language'},
      {'id': 4,  'title': 'Fix my code',              'description': 'Debug and fix code issues instantly'},
      {'id': 5,  'title': 'Write a story',            'description': 'Generate creative short stories'},
      {'id': 6,  'title': 'Explain a concept',        'description': 'Break down complex topics simply'},
      {'id': 7,  'title': 'Create a todo list',       'description': 'Organize your tasks efficiently'},
      {'id': 8,  'title': 'Draft a message',          'description': 'Write professional messages'},
      {'id': 9,  'title': 'Brainstorm ideas',         'description': 'Generate creative ideas on any topic'},
      {'id': 10, 'title': 'Proofread my text',        'description': 'Check grammar and spelling errors'},
      {'id': 11, 'title': 'Write a poem',             'description': 'Create beautiful poems on any theme'},
      {'id': 12, 'title': 'Explain code',             'description': 'Understand what a piece of code does'},
      {'id': 13, 'title': 'Create quiz questions',    'description': 'Generate quiz questions on any topic'},
      {'id': 14, 'title': 'Improve my writing',       'description': 'Make your writing clearer and better'},
      {'id': 15, 'title': 'Generate hashtags',        'description': 'Get trending hashtags for your post'},
      {'id': 16, 'title': 'Plan my day',              'description': 'Create a productive daily schedule'},
      {'id': 17, 'title': 'Write a cover letter',     'description': 'Create a professional cover letter'},
      {'id': 18, 'title': 'Explain a recipe',         'description': 'Get step-by-step cooking instructions'},
      {'id': 19, 'title': 'Motivational quote',       'description': 'Get an inspiring quote for the day'},
      {'id': 20, 'title': 'Learn a new word',         'description': 'Expand your vocabulary daily'},
      {'id': 21, 'title': 'Solve math problem',       'description': 'Get help with any math question'},
      {'id': 22, 'title': 'Travel itinerary',         'description': 'Plan your perfect trip itinerary'},
      {'id': 23, 'title': 'Write SQL query',          'description': 'Generate SQL for your database needs'},
      {'id': 24, 'title': 'Social media post',        'description': 'Create engaging social media content'},
      {'id': 25, 'title': 'Meeting agenda',           'description': 'Prepare a structured meeting agenda'},
      {'id': 26, 'title': 'Budget planner',           'description': 'Plan and manage your finances'},
      {'id': 27, 'title': 'Book summary',             'description': 'Get key takeaways from any book'},
      {'id': 28, 'title': 'Interview prep',           'description': 'Prepare answers for job interviews'},
      {'id': 29, 'title': 'Workout plan',             'description': 'Create a personalized fitness routine'},
      {'id': 30, 'title': 'News summary',             'description': 'Get a brief summary of latest news'},
      {'id': 31, 'title': 'Write a resume',           'description': 'Build a professional resume quickly'},
      {'id': 32, 'title': 'Explain AI concepts',      'description': 'Understand artificial intelligence basics'},
      {'id': 33, 'title': 'Create flashcards',        'description': 'Make study flashcards on any subject'},
      {'id': 34, 'title': 'Debug my error',           'description': 'Find and fix errors in your code'},
      {'id': 35, 'title': 'Write unit tests',         'description': 'Generate test cases for your functions'},
      {'id': 36, 'title': 'Explain data structures',  'description': 'Learn arrays, lists, trees and more'},
      {'id': 37, 'title': 'API documentation',        'description': 'Generate docs for your REST API'},
      {'id': 38, 'title': 'Color palette ideas',      'description': 'Get color combinations for your design'},
      {'id': 39, 'title': 'Write a blog post',        'description': 'Create SEO-friendly blog content'},
      {'id': 40, 'title': 'Language learning tips',   'description': 'Get tips for learning a new language'},
      {'id': 41, 'title': 'Explain Flutter widgets',  'description': 'Learn about Flutter UI components'},
      {'id': 42, 'title': 'Git commands help',        'description': 'Get help with Git version control'},
      {'id': 43, 'title': 'Design patterns',          'description': 'Learn software design patterns'},
      {'id': 44, 'title': 'Regex generator',          'description': 'Create regular expressions easily'},
      {'id': 45, 'title': 'App name ideas',           'description': 'Generate creative app name suggestions'},
      {'id': 46, 'title': 'Competitive analysis',     'description': 'Compare products or services quickly'},
      {'id': 47, 'title': 'Email subject lines',      'description': 'Write catchy email subject lines'},
      {'id': 48, 'title': 'Explain networking',       'description': 'Learn about TCP, HTTP, DNS and more'},
      {'id': 49, 'title': 'Mindfulness tips',         'description': 'Get tips for reducing stress and anxiety'},
      {'id': 50, 'title': 'Career advice',            'description': 'Get guidance for your career growth'},
    ];

    const limit = 10;
    const totalItems = 50;
    const totalPages = 5;
    final start = (page - 1) * limit;
    final end = min(start + limit, allSuggestions.length);
    final pageData = allSuggestions.sublist(start, end);

    return {
      'status': 'success',
      'data': pageData,
      'pagination': {
        'current_page': page,
        'total_pages': totalPages,
        'total_items': totalItems,
        'limit': limit,
        'has_next': page < totalPages,
        'has_previous': page > 1,
      }
    };
  }

  Map<String, dynamic> _sendChat(String message) {
    final replies = [
      'Flutter state management helps you manage UI updates efficiently using patterns like BLoC, Provider, or Riverpod.',
      'Flutter is an open-source UI toolkit by Google that lets you build natively compiled apps for mobile, web, and desktop from a single codebase.',
      'BLoC stands for Business Logic Component. It separates your UI from business logic using streams of events and states.',
      'SharedPreferences is a simple key-value storage solution in Flutter for persisting small amounts of data locally on the device.',
      'Dart is the programming language used by Flutter. It is strongly typed, object-oriented, and optimized for building fast UIs.',
      'REST APIs use HTTP methods like GET, POST, PUT, and DELETE to perform operations on resources over the internet.',
      'Navigation in Flutter uses a stack-based routing system. You use Navigator.push to go to a new screen and Navigator.pop to go back.',
      'Async and await in Dart allow you to write asynchronous code that reads like synchronous code, making it easier to handle API calls.',
      'Widgets are the basic building blocks of Flutter UI. Everything in Flutter is a widget, from buttons to layout containers.',
      'Clean architecture separates your app into layers: presentation, domain, and data. This makes your code more testable and maintainable.',
    ];

    final random = Random();
    final reply = replies[random.nextInt(replies.length)];

    return {
      'status': 'success',
      'reply': reply,
    };
  }

  // ─── Chat history matching assignment response format exactly ───
  Map<String, dynamic> _getChatHistory() {
    return {
      'status': 'success',
      'data': [
        {
          'sender': 'user',
          'message': 'What is Flutter?',
        },
        {
          'sender': 'assistant',
          'message': 'Flutter is an open-source UI toolkit by Google for building natively compiled applications for mobile, web, and desktop from a single codebase.',
        },
        {
          'sender': 'user',
          'message': 'Explain Flutter state management',
        },
        {
          'sender': 'assistant',
          'message': 'Flutter state management helps you manage UI updates efficiently. Popular approaches include BLoC, Provider, Riverpod, and GetX.',
        },
        {
          'sender': 'user',
          'message': 'What is the BLoC pattern?',
        },
        {
          'sender': 'assistant',
          'message': 'BLoC stands for Business Logic Component. It separates UI from business logic using events and states, making your code more scalable and testable.',
        },
      ],
    };
  }
}