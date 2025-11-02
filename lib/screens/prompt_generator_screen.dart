// screens/prompt_generator_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/prompt_models.dart';
import '../services/ai_service.dart';
import '../services/storage_service.dart';

class PromptGeneratorScreen extends StatefulWidget {
  const PromptGeneratorScreen({super.key});

  @override
  State<PromptGeneratorScreen> createState() => _PromptGeneratorScreenState();
}

class _PromptGeneratorScreenState extends State<PromptGeneratorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userInputController = TextEditingController();
  final _aiService = AIService();
  final _storageService = StorageService();
  
  PromptCategory _selectedCategory = PromptCategory.general;
  PromptComplexity _selectedComplexity = PromptComplexity.simple;
  
  final _contextControllers = {
    'projectType': TextEditingController(),
    'targetAudience': TextEditingController(),
    'techStack': TextEditingController(),
    'constraints': TextEditingController(),
    'designPreferences': TextEditingController(),
    'securityRequirements': TextEditingController(),
    'customKnowledge': TextEditingController(),
  };

  String? _generatedPrompt;
  bool _isGenerating = false;
  bool _showAdvancedOptions = false;
  List<String> _suggestions = [];
  bool _isLoadingSuggestions = false;

  @override
  void dispose() {
    _userInputController.dispose();
    _contextControllers.values.forEach((controller) => controller.dispose());
    super.dispose();
  }

  Future<void> _generatePrompt() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isGenerating = true;
      _generatedPrompt = null;
      _suggestions = [];
    });

    try {
      final context = PromptContext(
        projectType: _contextControllers['projectType']!.text.isEmpty 
            ? null 
            : _contextControllers['projectType']!.text,
        targetAudience: _contextControllers['targetAudience']!.text.isEmpty 
            ? null 
            : _contextControllers['targetAudience']!.text,
        techStack: _contextControllers['techStack']!.text.isEmpty 
            ? null 
            : _contextControllers['techStack']!.text,
        constraints: _contextControllers['constraints']!.text.isEmpty 
            ? null 
            : _contextControllers['constraints']!.text,
        designPreferences: _contextControllers['designPreferences']!.text.isEmpty 
            ? null 
            : _contextControllers['designPreferences']!.text,
        securityRequirements: _contextControllers['securityRequirements']!.text.isEmpty 
            ? null 
            : _contextControllers['securityRequirements']!.text,
        customKnowledge: _contextControllers['customKnowledge']!.text.isEmpty 
            ? null 
            : _contextControllers['customKnowledge']!.text,
      );

      final prompt = await _aiService.generatePrompt(
        userInput: _userInputController.text,
        category: _selectedCategory,
        complexity: _selectedComplexity,
        context: context,
      );

      setState(() {
        _generatedPrompt = prompt;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      setState(() {
        _isGenerating = false;
      });
    }
  }

  Future<void> _enhancePrompt() async {
    if (_userInputController.text.isEmpty) return;

    setState(() {
      _isGenerating = true;
    });

    try {
      final enhanced = await _aiService.enhancePrompt(_userInputController.text);
      setState(() {
        _generatedPrompt = enhanced;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      setState(() {
        _isGenerating = false;
      });
    }
  }

  Future<void> _getSuggestions() async {
    if (_generatedPrompt == null) return;

    setState(() {
      _isLoadingSuggestions = true;
    });

    try {
      final suggestions = await _aiService.suggestImprovements(_generatedPrompt!);
      setState(() {
        _suggestions = suggestions;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      setState(() {
        _isLoadingSuggestions = false;
      });
    }
  }

  Future<void> _savePrompt() async {
    if (_generatedPrompt == null) return;

    final prompt = GeneratedPrompt(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _userInputController.text.length > 50 
          ? '${_userInputController.text.substring(0, 50)}...'
          : _userInputController.text,
      content: _generatedPrompt!,
      category: _selectedCategory,
      complexity: _selectedComplexity,
      createdAt: DateTime.now(),
      context: PromptContext(
        projectType: _contextControllers['projectType']!.text.isEmpty 
            ? null 
            : _contextControllers['projectType']!.text,
        targetAudience: _contextControllers['targetAudience']!.text.isEmpty 
            ? null 
            : _contextControllers['targetAudience']!.text,
        techStack: _contextControllers['techStack']!.text.isEmpty 
            ? null 
            : _contextControllers['techStack']!.text,
      ),
    );

    try {
      await _storageService.savePrompt(prompt);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Prompt saved to library'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving: ${e.toString()}')),
        );
      }
    }
  }

  void _copyToClipboard() {
    if (_generatedPrompt != null) {
      Clipboard.setData(ClipboardData(text: _generatedPrompt!));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Prompt copied to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Prompt Generator'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildInputSection(),
              const SizedBox(height: 16),
              _buildCategorySection(),
              const SizedBox(height: 16),
              _buildComplexitySection(),
              const SizedBox(height: 16),
              _buildAdvancedOptionsToggle(),
              if (_showAdvancedOptions) ...[
                const SizedBox(height: 16),
                _buildAdvancedOptions(),
              ],
              const SizedBox(height: 24),
              _buildActionButtons(),
              if (_isGenerating) ...[
                const SizedBox(height: 24),
                const Center(child: CircularProgressIndicator()),
              ],
              if (_generatedPrompt != null) ...[
                const SizedBox(height: 24),
                _buildGeneratedPromptCard(),
              ],
              if (_suggestions.isNotEmpty) ...[
                const SizedBox(height: 16),
                _buildSuggestionsCard(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What do you want to build?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _userInputController,
              decoration: const InputDecoration(
                hintText: 'e.g., A task management app with real-time sync',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.create),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please describe what you want to build';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: PromptCategory.values.map((category) {
                return ChoiceChip(
                  label: Text(_getCategoryLabel(category)),
                  selected: _selectedCategory == category,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComplexitySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Complexity',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            SegmentedButton<PromptComplexity>(
              segments: const [
                ButtonSegment(
                  value: PromptComplexity.simple,
                  label: Text('Simple'),
                  icon: Icon(Icons.looks_one),
                ),
                ButtonSegment(
                  value: PromptComplexity.intermediate,
                  label: Text('Intermediate'),
                  icon: Icon(Icons.looks_two),
                ),
                ButtonSegment(
                  value: PromptComplexity.complex,
                  label: Text('Complex'),
                  icon: Icon(Icons.looks_3),
                ),
              ],
              selected: {_selectedComplexity},
              onSelectionChanged: (Set<PromptComplexity> newSelection) {
                setState(() {
                  _selectedComplexity = newSelection.first;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedOptionsToggle() {
    return Card(
      child: InkWell(
        onTap: () {
          setState(() {
            _showAdvancedOptions = !_showAdvancedOptions;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.tune),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Advanced Options',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Icon(
                _showAdvancedOptions 
                    ? Icons.expand_less 
                    : Icons.expand_more,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdvancedOptions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContextField(
              'Project Type',
              'projectType',
              'e.g., Web app, Mobile app, API',
            ),
            const SizedBox(height: 12),
            _buildContextField(
              'Target Audience',
              'targetAudience',
              'e.g., Developers, End users, Businesses',
            ),
            const SizedBox(height: 12),
            _buildContextField(
              'Tech Stack',
              'techStack',
              'e.g., React, Node.js, PostgreSQL',
            ),
            const SizedBox(height: 12),
            _buildContextField(
              'Constraints',
              'constraints',
              'e.g., Must work offline, Load time < 2s',
            ),
            const SizedBox(height: 12),
            _buildContextField(
              'Design Preferences',
              'designPreferences',
              'e.g., Material Design, Dark mode, Minimalist',
            ),
            const SizedBox(height: 12),
            _buildContextField(
              'Security Requirements',
              'securityRequirements',
              'e.g., OAuth 2.0, HTTPS only, Data encryption',
            ),
            const SizedBox(height: 12),
            _buildContextField(
              'Custom Knowledge',
              'customKnowledge',
              'Any specific guidelines or requirements',
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContextField(
    String label,
    String key,
    String hint, {
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _contextControllers[key],
          decoration: InputDecoration(
            hintText: hint,
            border: const OutlineInputBorder(),
            isDense: true,
          ),
          maxLines: maxLines,
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _isGenerating ? null : _generatePrompt,
            icon: const Icon(Icons.auto_awesome),
            label: const Text('Generate Prompt'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _isGenerating ? null : _enhancePrompt,
            icon: const Icon(Icons.upgrade),
            label: const Text('Enhance'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGeneratedPromptCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Generated Prompt',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: _copyToClipboard,
                  tooltip: 'Copy to clipboard',
                ),
                IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: _savePrompt,
                  tooltip: 'Save to library',
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 8),
            SelectableText(
              _generatedPrompt!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Center(
              child: OutlinedButton.icon(
                onPressed: _isLoadingSuggestions ? null : _getSuggestions,
                icon: _isLoadingSuggestions
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.lightbulb_outline),
                label: const Text('Get Improvement Suggestions'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestionsCard() {
    return Card(
      color: Colors.amber.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb, color: Colors.amber.shade700),
                const SizedBox(width: 8),
                Text(
                  'Improvement Suggestions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...List.generate(_suggestions.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${index + 1}. ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Text(_suggestions[index]),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  String _getCategoryLabel(PromptCategory category) {
    switch (category) {
      case PromptCategory.webDevelopment:
        return 'Web Dev';
      case PromptCategory.mobileDevelopment:
        return 'Mobile Dev';
      case PromptCategory.uiDesign:
        return 'UI Design';
      case PromptCategory.backend:
        return 'Backend';
      case PromptCategory.debugging:
        return 'Debugging';
      case PromptCategory.codeRefactoring:
        return 'Refactoring';
      case PromptCategory.documentation:
        return 'Documentation';
      case PromptCategory.testing:
        return 'Testing';
      case PromptCategory.creative:
        return 'Creative';
      case PromptCategory.general:
        return 'General';
    }
  }
}