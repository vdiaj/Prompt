// models/prompt_models.dart

enum PromptCategory {
  webDevelopment,
  mobileDevelopment,
  uiDesign,
  backend,
  debugging,
  codeRefactoring,
  documentation,
  testing,
  creative,
  general,
}

enum PromptComplexity {
  simple,
  intermediate,
  complex,
}

class PromptContext {
  final String? projectType;
  final String? targetAudience;
  final String? techStack;
  final String? constraints;
  final String? designPreferences;
  final String? securityRequirements;
  final String? customKnowledge;

  PromptContext({
    this.projectType,
    this.targetAudience,
    this.techStack,
    this.constraints,
    this.designPreferences,
    this.securityRequirements,
    this.customKnowledge,
  });

  Map<String, dynamic> toMap() {
    return {
      'projectType': projectType,
      'targetAudience': targetAudience,
      'techStack': techStack,
      'constraints': constraints,
      'designPreferences': designPreferences,
      'securityRequirements': securityRequirements,
      'customKnowledge': customKnowledge,
    };
  }

  factory PromptContext.fromMap(Map<String, dynamic> map) {
    return PromptContext(
      projectType: map['projectType'],
      targetAudience: map['targetAudience'],
      techStack: map['techStack'],
      constraints: map['constraints'],
      designPreferences: map['designPreferences'],
      securityRequirements: map['securityRequirements'],
      customKnowledge: map['customKnowledge'],
    );
  }
}

class GeneratedPrompt {
  final String id;
  final String title;
  final String content;
  final PromptCategory category;
  final PromptComplexity complexity;
  final PromptContext? context;
  final DateTime createdAt;
  final List<String> tags;
  final bool isFavorite;

  GeneratedPrompt({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.complexity,
    this.context,
    required this.createdAt,
    this.tags = const [],
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category.name,
      'complexity': complexity.name,
      'context': context?.toMap(),
      'createdAt': createdAt.toIso8601String(),
      'tags': tags,
      'isFavorite': isFavorite,
    };
  }

  factory GeneratedPrompt.fromMap(Map<String, dynamic> map) {
    return GeneratedPrompt(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      category: PromptCategory.values.firstWhere(
        (e) => e.name == map['category'],
        orElse: () => PromptCategory.general,
      ),
      complexity: PromptComplexity.values.firstWhere(
        (e) => e.name == map['complexity'],
        orElse: () => PromptComplexity.simple,
      ),
      context: map['context'] != null 
          ? PromptContext.fromMap(map['context']) 
          : null,
      createdAt: DateTime.parse(map['createdAt']),
      tags: List<String>.from(map['tags'] ?? []),
      isFavorite: map['isFavorite'] ?? false,
    );
  }

  GeneratedPrompt copyWith({
    String? id,
    String? title,
    String? content,
    PromptCategory? category,
    PromptComplexity? complexity,
    PromptContext? context,
    DateTime? createdAt,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return GeneratedPrompt(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      complexity: complexity ?? this.complexity,
      context: context ?? this.context,
      createdAt: createdAt ?? this.createdAt,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class PromptTemplate {
  final String id;
  final String name;
  final String description;
  final PromptCategory category;
  final String templateContent;
  final List<String> placeholders;

  PromptTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.templateContent,
    required this.placeholders,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category.name,
      'templateContent': templateContent,
      'placeholders': placeholders,
    };
  }

  factory PromptTemplate.fromMap(Map<String, dynamic> map) {
    return PromptTemplate(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      category: PromptCategory.values.firstWhere(
        (e) => e.name == map['category'],
        orElse: () => PromptCategory.general,
      ),
      templateContent: map['templateContent'],
      placeholders: List<String>.from(map['placeholders']),
    );
  }
}