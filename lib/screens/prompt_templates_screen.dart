// screens/prompt_templates_screen.dart
import 'package:flutter/material.dart';
import '../models/prompt_models.dart';
import '../data/template_data.dart';

class PromptTemplatesScreen extends StatefulWidget {
  const PromptTemplatesScreen({super.key});

  @override
  State<PromptTemplatesScreen> createState() => _PromptTemplatesScreenState();
}

class _PromptTemplatesScreenState extends State<PromptTemplatesScreen> {
  final _templates = TemplateData.templates;
  PromptCategory? _filterCategory;

  List<PromptTemplate> get _filteredTemplates {
    if (_filterCategory == null) {
      return _templates;
    }
    return _templates.where((t) => t.category == _filterCategory).toList();
  }

  void _showTemplateDialog(PromptTemplate template) {
    final controllers = <String, TextEditingController>{};
    
    for (final placeholder in template.placeholders) {
      controllers[placeholder] = TextEditingController();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(template.name),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(template.description),
              const SizedBox(height: 16),
              ...template.placeholders.map((placeholder) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: controllers[placeholder],
                    decoration: InputDecoration(
                      labelText: placeholder.replaceAll('_', ' ').toUpperCase(),
                      border: const OutlineInputBorder(),
                    ),
                    maxLines: placeholder.contains('description') ? 3 : 1,
                  ),
                );
              }),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              String result = template.templateContent;
              
              controllers.forEach((key, controller) {
                result = result.replaceAll('{$key}', controller.text);
              });

              Navigator.pop(context);
              _showResultDialog(result);
            },
            child: const Text('Generate'),
          ),
        ],
      ),
    );
  }

  void _showResultDialog(String prompt) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Generated Prompt'),
        content: SingleChildScrollView(
          child: SelectableText(prompt),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              // Copy to clipboard functionality would go here
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Copied to clipboard')),
              );
            },
            child: const Text('Copy'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prompt Templates'),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('All'),
                    selected: _filterCategory == null,
                    onSelected: (selected) {
                      setState(() {
                        _filterCategory = null;
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  ...PromptCategory.values.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(_getCategoryLabel(category)),
                        selected: _filterCategory == category,
                        onSelected: (selected) {
                          setState(() {
                            _filterCategory = selected ? category : null;
                          });
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredTemplates.length,
              itemBuilder: (context, index) {
                final template = _filteredTemplates[index];
                return _buildTemplateCard(template);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(PromptTemplate template) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _showTemplateDialog(template),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      template.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Chip(
                    label: Text(_getCategoryLabel(template.category)),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                template.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: template.placeholders.map((placeholder) {
                  return Chip(
                    label: Text(
                      placeholder.replaceAll('_', ' '),
                      style: const TextStyle(fontSize: 12),
                    ),
                    visualDensity: VisualDensity.compact,
                    backgroundColor: Colors.blue.shade50,
                  );
                }).toList(),
              ),
            ],
          ),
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