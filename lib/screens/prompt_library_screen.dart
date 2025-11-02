// screens/prompt_library_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/prompt_models.dart';
import '../services/storage_service.dart';

class PromptLibraryScreen extends StatefulWidget {
  const PromptLibraryScreen({super.key});

  @override
  State<PromptLibraryScreen> createState() => _PromptLibraryScreenState();
}

class _PromptLibraryScreenState extends State<PromptLibraryScreen> {
  final _storageService = StorageService();
  final _searchController = TextEditingController();
  
  List<GeneratedPrompt> _prompts = [];
  List<GeneratedPrompt> _filteredPrompts = [];
  bool _isLoading = true;
  PromptCategory? _filterCategory;
  bool _showFavoritesOnly = false;

  @override
  void initState() {
    super.initState();
    _loadPrompts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPrompts() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final prompts = await _storageService.getAllPrompts();
      setState(() {
        _prompts = prompts;
        _applyFilters();
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading prompts: $e')),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _applyFilters() {
    var filtered = List<GeneratedPrompt>.from(_prompts);

    // Apply category filter
    if (_filterCategory != null) {
      filtered = filtered.where((p) => p.category == _filterCategory).toList();
    }

    // Apply favorites filter
    if (_showFavoritesOnly) {
      filtered = filtered.where((p) => p.isFavorite).toList();
    }

    // Apply search filter
    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((p) {
        return p.title.toLowerCase().contains(query) ||
               p.content.toLowerCase().contains(query);
      }).toList();
    }

    setState(() {
      _filteredPrompts = filtered;
    });
  }

  Future<void> _toggleFavorite(GeneratedPrompt prompt) async {
    final updated = prompt.copyWith(isFavorite: !prompt.isFavorite);
    await _storageService.updatePrompt(updated);
    _loadPrompts();
  }

  Future<void> _deletePrompt(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Prompt'),
        content: const Text('Are you sure you want to delete this prompt?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _storageService.deletePrompt(id);
      _loadPrompts();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Prompt deleted')),
        );
      }
    }
  }

  void _copyPrompt(String content) {
    Clipboard.setData(ClipboardData(text: content));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Prompt copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showPromptDetails(GeneratedPrompt prompt) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        prompt.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        prompt.isFavorite ? Icons.favorite : Icons.favorite_border,
                      ),
                      onPressed: () {
                        _toggleFavorite(prompt);
                        Navigator.pop(context);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy),
                      onPressed: () {
                        _copyPrompt(prompt.content);
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
                const Divider(),
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailChips(prompt),
                        const SizedBox(height: 16),
                        Text(
                          'Content',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        SelectableText(
                          prompt.content,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (prompt.context != null) ...[
                          const SizedBox(height: 16),
                          Text(
                            'Context',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          _buildContextInfo(prompt.context!),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailChips(GeneratedPrompt prompt) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        Chip(
          label: Text(_getCategoryLabel(prompt.category)),
          avatar: const Icon(Icons.category, size: 16),
        ),
        Chip(
          label: Text(_getComplexityLabel(prompt.complexity)),
          avatar: const Icon(Icons.speed, size: 16),
        ),
        Chip(
          label: Text(_formatDate(prompt.createdAt)),
          avatar: const Icon(Icons.calendar_today, size: 16),
        ),
      ],
    );
  }

  Widget _buildContextInfo(PromptContext context) {
    final items = <Widget>[];

    if (context.projectType != null) {
      items.add(_buildContextItem('Project Type', context.projectType!));
    }
    if (context.targetAudience != null) {
      items.add(_buildContextItem('Target Audience', context.targetAudience!));
    }
    if (context.techStack != null) {
      items.add(_buildContextItem('Tech Stack', context.techStack!));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items,
    );
  }

  Widget _buildContextItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prompt Library'),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              _showFavoritesOnly ? Icons.favorite : Icons.favorite_border,
            ),
            onPressed: () {
              setState(() {
                _showFavoritesOnly = !_showFavoritesOnly;
                _applyFilters();
              });
            },
            tooltip: 'Show favorites only',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search prompts...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _applyFilters();
                            },
                          )
                        : null,
                  ),
                  onChanged: (value) => _applyFilters(),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _filterCategory == null,
                        onSelected: (selected) {
                          setState(() {
                            _filterCategory = null;
                            _applyFilters();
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
                                _applyFilters();
                              });
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredPrompts.isEmpty
                    ? _buildEmptyState()
                    : RefreshIndicator(
                        onRefresh: _loadPrompts,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredPrompts.length,
                          itemBuilder: (context, index) {
                            final prompt = _filteredPrompts[index];
                            return _buildPromptCard(prompt);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.library_books_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No prompts yet',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Generate and save prompts to see them here',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptCard(GeneratedPrompt prompt) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _showPromptDetails(prompt),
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
                      prompt.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      prompt.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: prompt.isFavorite ? Colors.red : null,
                    ),
                    onPressed: () => _toggleFavorite(prompt),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                prompt.content,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Chip(
                    label: Text(_getCategoryLabel(prompt.category)),
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(_getComplexityLabel(prompt.complexity)),
                    visualDensity: VisualDensity.compact,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () => _copyPrompt(prompt.content),
                    tooltip: 'Copy',
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deletePrompt(prompt.id),
                    tooltip: 'Delete',
                  ),
                ],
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

  String _getComplexityLabel(PromptComplexity complexity) {
    switch (complexity) {
      case PromptComplexity.simple:
        return 'Simple';
      case PromptComplexity.intermediate:
        return 'Intermediate';
      case PromptComplexity.complex:
        return 'Complex';
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}