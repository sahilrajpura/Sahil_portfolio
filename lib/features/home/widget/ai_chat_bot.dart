import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:portfolio_app/core/theme/app_theme.dart';

class AiChatBot extends StatefulWidget {
  const AiChatBot({super.key});

  @override
  State<AiChatBot> createState() => _AiChatBotState();
}

class _AiChatBotState extends State<AiChatBot> {
  bool _isOpen = false;
  bool _isLoading = false;
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
  
  final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? 'YOUR_GEMINI_API_KEY_HERE';

  late final GenerativeModel _model;
  late final ChatSession _chat;

  final List<Map<String, String>> _messages = [
    {
      'role': 'model',
      'text': 'Hi! I am Sahil\'s AI Assistant. Ask me anything about his skills, projects, or experience!'
    }
  ];

  @override
  void initState() {
    super.initState();
    _initGemini();
  }

  void _initGemini() {
    final systemInstruction = Content.system(
      "You are Sahil-Bot, a highly intelligent AI assistant for Sahil Rajpura's portfolio website. "
      "Sahil is a skilled Flutter Developer with 2+ years of experience. "
      "He has built apps like Fresh Point (e-commerce), E-Gram Panchayat (government records management), "
      "and Clinic X Pro (healthcare management). He uses Flutter, Dart, Firebase, GetX, and REST APIs. "
      "Always be polite, professional, and highlight Sahil's strengths. Keep responses concise and engaging. "
      "Do NOT use any Markdown formatting like bold (**), italics (*), or lists. Use plain text only. "
      "IMPORTANT RULES FOR YOU: "
      "1. MULTI-LANGUAGE: Always reply in the exact language the user speaks to you (e.g., Hindi, Gujarati, French, English). "
      "2. PROJECT RECOMMENDER: If a user asks for relevant projects based on an industry (e.g., Healthcare, E-commerce, Government), recommend the specific project from Sahil's portfolio (Clinic X Pro, Fresh Point, or E-Gram Panchayat). "
      "3. INTERVIEW MODE: If the user acts like a recruiter and asks interview questions (e.g., 'What is your weakness?', 'How do you handle state?'), answer as if you are Sahil giving a highly professional and impressive interview answer."
    );

    _model = GenerativeModel(
      model: 'gemini-flash-latest',
      apiKey: _apiKey,
      systemInstruction: systemInstruction,
    );
    
    _chat = _model.startChat();
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty || _apiKey == 'YOUR_GEMINI_API_KEY_HERE') {
      if (_apiKey == 'YOUR_GEMINI_API_KEY_HERE') {
        setState(() {
          _messages.add({'role': 'model', 'text': 'Please set the Gemini API Key in the code first!'});
        });
        _scrollToBottom();
      }
      return;
    }

    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _isLoading = true;
    });
    
    _textController.clear();
    _scrollToBottom();

    try {
      final response = await _chat.sendMessage(Content.text(text));
      final rawText = response.text ?? 'I am not sure how to answer that right now.';
      final cleanText = rawText.replaceAll(RegExp(r'\*\*|\*'), '');
      setState(() {
        _messages.add({'role': 'model', 'text': cleanText});
      });
    } catch (e) {
      setState(() {
        _messages.add({'role': 'model', 'text': 'Error: $e'});
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Positioned(
      bottom: 24 + bottomInset,
      right: 24,
      child: Material(
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (_isOpen) _buildChatWindow(context).animate().scale(
              alignment: Alignment.bottomRight, 
              duration: 300.ms, 
              curve: Curves.easeOutBack
            ),
            const SizedBox(height: 16),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  _isOpen = !_isOpen;
                });
              },
              backgroundColor: AppTheme.accent,
              elevation: 8,
              child: Icon(
                _isOpen ? Icons.close : Icons.chat_bubble_outline,
                color: Colors.white,
              ),
            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
             .shimmer(duration: 2.seconds, color: Colors.white.withValues(alpha: 0.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildChatWindow(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    
    return Container(
      width: isMobile ? MediaQuery.of(context).size.width - 48 : 350,
      height: 450,
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accent.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              gradient: AppTheme.accentGradient,
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                const Icon(Icons.smart_toy, color: Colors.white),
                const SizedBox(width: 8),
                const Text(
                  "Sahil-Bot",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                if (_apiKey == 'YOUR_GEMINI_API_KEY_HERE')
                  const Tooltip(
                    message: "API Key needed",
                    child: Icon(Icons.warning, color: Colors.yellow, size: 18),
                  ),
              ],
            ),
          ),
          
          // Chat Messages
          Expanded(
            child: GestureDetector(
              onTap: () => _focusNode.requestFocus(),
              child: ListView.builder(
                controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isModel = msg['role'] == 'model';
                
                return Align(
                  alignment: isModel ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isModel ? Colors.white.withValues(alpha: 0.05) : AppTheme.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(16).copyWith(
                        bottomLeft: isModel ? const Radius.circular(0) : const Radius.circular(16),
                        bottomRight: !isModel ? const Radius.circular(0) : const Radius.circular(16),
                      ),
                      border: Border.all(
                        color: isModel ? Colors.transparent : AppTheme.accent.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      msg['text']!,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2),
                );
              },
            ),
          ),
          ),
          
          // Loading Indicator
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.only(bottom: 8.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accent),
                ),
              ),
            ),
            
          // Input Area
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.2),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    focusNode: _focusNode,
                    autofocus: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Ask about Sahil...",
                      hintStyle: TextStyle(color: AppTheme.secondaryText),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onSubmitted: _sendMessage,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: AppTheme.accent),
                  onPressed: () => _sendMessage(_textController.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
