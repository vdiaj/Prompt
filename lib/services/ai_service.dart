// services/ai_service.dart
import 'package:firebase_ai/firebase_ai.dart';
import '../models/prompt_models.dart';

class AIService {
  late final GenerativeModel _model;
  late final GenerativeModel _enhancementModel;

  AIService() {
    // Main model for prompt generation
    _model = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-2.0-flash-exp',
      systemInstruction: Content.system('''You are an expert prompt engineer specializing in creating effective prompts for AI development tools and large language models.

Your expertise includes:
1. Breaking down complex tasks into clear, actionable steps
2. Providing specific context and constraints
3. Using positive instructions rather than negative constraints
4. Structuring prompts for iterative development
5. Including examples and technical specifications
6. Considering user experience and design principles

When generating prompts, you should:
- Be specific and detailed
- Provide clear context about the project and goals
- Break large tasks into smaller, testable components
- Include technical requirements and constraints
- Specify UI/UX preferences when relevant
- Add error handling considerations
- Use structured formatting for clarity
- Include checkpoints for iterative development

Follow these principles from leading AI development platforms:
- v0: Start with simple prompts, enhance with details, break down complex projects
- Lovable: Include project guidelines, user personas, design assets, coding conventions
- Bolt: Be explicit about changes, start with architecture, add components incrementally
- Firebase Studio: Be specific, provide context, use examples, iterate and refine
- Replit: Checkpoint progress, debug with specifics, show relevant code, specify outcomes
- GitHub Copilot: Break down problems logically, provide code context

Always create prompts that are production-ready and comprehensive.'''),
    );

    // Model for prompt enhancement
    _enhancementModel = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-2.0-flash-exp',
      systemInstruction: Content.system('''You are a prompt enhancement specialist. 
Your job is to take simple, basic prompts and enhance them with:
- Specific technical details
- Clear constraints and requirements
- Better structure and formatting
- Context that improves results
- Examples when helpful
- Step-by-step breakdowns for complex tasks

Make prompts comprehensive but not overwhelming.'''),
    );
  }

  Future<String> generatePrompt({
    required String userInput,
    required PromptCategory category,
    required PromptComplexity complexity,
    PromptContext? context,
  }) async {
    try {
      final promptInstructions = _buildPromptInstructions(
        userInput: userInput,
        category: category,
        complexity: complexity,
        context: context,
      );

      final response = await _model.generateContent([
        Content.text(promptInstructions),
      ]);

      return response.text ?? 'Failed to generate prompt';
    } catch (e) {
      throw Exception('Error generating prompt: $e');
    }
  }

  Future<String> enhancePrompt(String basicPrompt) async {
    try {
      final enhancementRequest = '''Enhance this prompt to make it more effective:

"$basicPrompt"

Add specific details, technical requirements, clear structure, and context that will help generate better results. Keep the core intent but make it production-ready.''';

      final response = await _enhancementModel.generateContent([
        Content.text(enhancementRequest),
      ]);

      return response.text ?? 'Failed to enhance prompt';
    } catch (e) {
      throw Exception('Error enhancing prompt: $e');
    }
  }

  Future<String> debugPrompt({
    required String originalPrompt,
    required String issueDescription,
  }) async {
    try {
      final debugRequest = '''I have a prompt that isn't producing good results. Help me debug and improve it.

Original Prompt:
$originalPrompt

Issue/Problem:
$issueDescription

Provide:
1. Analysis of what might be wrong
2. Specific improvements to make
3. A revised, better version of the prompt''';

      final response = await _model.generateContent([
        Content.text(debugRequest),
      ]);

      return response.text ?? 'Failed to debug prompt';
    } catch (e) {
      throw Exception('Error debugging prompt: $e');
    }
  }

  Future<List<String>> suggestImprovements(String prompt) async {
    try {
      final suggestionRequest = '''Analyze this prompt and suggest 5 specific improvements:

"$prompt"

Provide a numbered list of actionable improvements.''';

      final response = await _model.generateContent([
        Content.text(suggestionRequest),
      ]);

      final text = response.text ?? '';
      return _parseImprovements(text);
    } catch (e) {
      throw Exception('Error suggesting improvements: $e');
    }
  }

  String _buildPromptInstructions({
    required String userInput,
    required PromptCategory category,
    required PromptComplexity complexity,
    PromptContext? context,
  }) {
    final buffer = StringBuffer();
    
    buffer.writeln('Generate a high-quality prompt for the following request:');
    buffer.writeln();
    buffer.writeln('User Request: $userInput');
    buffer.writeln();
    buffer.writeln('Category: ${category.name}');
    buffer.writeln('Complexity Level: ${complexity.name}');
    buffer.writeln();

    if (context != null) {
      buffer.writeln('Additional Context:');
      if (context.projectType != null) {
        buffer.writeln('- Project Type: ${context.projectType}');
      }
      if (context.targetAudience != null) {
        buffer.writeln('- Target Audience: ${context.targetAudience}');
      }
      if (context.techStack != null) {
        buffer.writeln('- Tech Stack: ${context.techStack}');
      }
      if (context.constraints != null) {
        buffer.writeln('- Constraints: ${context.constraints}');
      }
      if (context.designPreferences != null) {
        buffer.writeln('- Design Preferences: ${context.designPreferences}');
      }
      if (context.securityRequirements != null) {
        buffer.writeln('- Security: ${context.securityRequirements}');
      }
      if (context.customKnowledge != null) {
        buffer.writeln('- Custom Knowledge: ${context.customKnowledge}');
      }
      buffer.writeln();
    }

    buffer.writeln('Generate a detailed, production-ready prompt that:');
    buffer.writeln('1. Is specific and actionable');
    buffer.writeln('2. Includes clear technical requirements');
    buffer.writeln('3. Breaks down the task appropriately for ${complexity.name} level');
    buffer.writeln('4. Provides necessary context and constraints');
    buffer.writeln('5. Follows best practices for ${category.name}');
    
    if (complexity == PromptComplexity.complex) {
      buffer.writeln('6. Includes a step-by-step development approach');
      buffer.writeln('7. Suggests checkpoints for testing and validation');
    }

    return buffer.toString();
  }

  List<String> _parseImprovements(String text) {
    final improvements = <String>[];
    final lines = text.split('\n');
    
    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;
      
      // Look for numbered items
      final match = RegExp(r'^\d+\.?\s*(.+)$').firstMatch(line);
      if (match != null) {
        improvements.add(match.group(1)!.trim());
      }
    }
    
    return improvements.isEmpty 
        ? ['No specific improvements identified']
        : improvements;
  }
}