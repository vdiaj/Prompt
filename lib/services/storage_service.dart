// services/storage_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prompt_models.dart';

class StorageService {
  static const String _promptsKey = 'saved_prompts';
  
  Future<void> savePrompt(GeneratedPrompt prompt) async {
    final prefs = await SharedPreferences.getInstance();
    final prompts = await getAllPrompts();
    
    // Add new prompt to the beginning
    prompts.insert(0, prompt);
    
    // Convert to JSON
    final jsonList = prompts.map((p) => jsonEncode(p.toMap())).toList();
    
    await prefs.setStringList(_promptsKey, jsonList);
  }

  Future<List<GeneratedPrompt>> getAllPrompts() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_promptsKey) ?? [];
    
    return jsonList.map((jsonStr) {
      final map = jsonDecode(jsonStr) as Map<String, dynamic>;
      return GeneratedPrompt.fromMap(map);
    }).toList();
  }

  Future<void> deletePrompt(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final prompts = await getAllPrompts();
    
    prompts.removeWhere((p) => p.id == id);
    
    final jsonList = prompts.map((p) => jsonEncode(p.toMap())).toList();
    await prefs.setStringList(_promptsKey, jsonList);
  }

  Future<void> updatePrompt(GeneratedPrompt prompt) async {
    final prefs = await SharedPreferences.getInstance();
    final prompts = await getAllPrompts();
    
    final index = prompts.indexWhere((p) => p.id == prompt.id);
    if (index != -1) {
      prompts[index] = prompt;
      final jsonList = prompts.map((p) => jsonEncode(p.toMap())).toList();
      await prefs.setStringList(_promptsKey, jsonList);
    }
  }

  Future<List<GeneratedPrompt>> searchPrompts(String query) async {
    final prompts = await getAllPrompts();
    final lowercaseQuery = query.toLowerCase();
    
    return prompts.where((prompt) {
      return prompt.title.toLowerCase().contains(lowercaseQuery) ||
             prompt.content.toLowerCase().contains(lowercaseQuery) ||
             prompt.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  Future<List<GeneratedPrompt>> getPromptsByCategory(PromptCategory category) async {
    final prompts = await getAllPrompts();
    return prompts.where((p) => p.category == category).toList();
  }

  Future<List<GeneratedPrompt>> getFavoritePrompts() async {
    final prompts = await getAllPrompts();
    return prompts.where((p) => p.isFavorite).toList();
  }
}