// data/template_data.dart
import '../models/prompt_models.dart';

class TemplateData {
  static final List<PromptTemplate> templates = [
    // Web Development Templates
    PromptTemplate(
      id: 'web_crud_app',
      name: 'CRUD Application',
      description: 'Create a full-featured CRUD application with data management',
      category: PromptCategory.webDevelopment,
      templateContent: '''Create a {app_type} application for managing {resource_name}.

Requirements:
- Users should be able to create, read, update, and delete {resource_name}
- Include form validation for all input fields
- Add search and filtering functionality
- Implement pagination for the list view
- Use {tech_stack} for the implementation
- Include error handling and loading states
- Follow {design_system} design principles
- Add responsive design for mobile and desktop

Data fields to include:
{data_fields}

Additional features:
- {additional_features}

The application should be production-ready with proper error handling and user feedback.''',
      placeholders: [
        'app_type',
        'resource_name',
        'tech_stack',
        'design_system',
        'data_fields',
        'additional_features',
      ],
    ),
    PromptTemplate(
      id: 'web_dashboard',
      name: 'Dashboard Application',
      description: 'Create an interactive dashboard with data visualization',
      category: PromptCategory.webDevelopment,
      templateContent: '''Create a comprehensive dashboard for {dashboard_purpose}.

Layout Requirements:
- Header with navigation and user profile
- Sidebar with main menu items
- Main content area with {number_of_sections} key sections
- Use {design_system} for consistent styling

Key Sections:
{sections_description}

Data Visualization:
- Include charts for: {chart_types}
- Real-time data updates where applicable
- Interactive filtering and date range selection

Technical Requirements:
- Built with {tech_stack}
- Responsive design for desktop and tablet
- Dark mode support
- Performance optimized for large datasets

Additional Features:
{additional_features}''',
      placeholders: [
        'dashboard_purpose',
        'number_of_sections',
        'design_system',
        'sections_description',
        'chart_types',
        'tech_stack',
        'additional_features',
      ],
    ),
    PromptTemplate(
      id: 'web_landing_page',
      name: 'Landing Page',
      description: 'Create a modern, conversion-focused landing page',
      category: PromptCategory.webDevelopment,
      templateContent: '''Create a high-converting landing page for {product_or_service}.

Target Audience: {target_audience}

Sections to Include:
1. Hero Section:
   - Compelling headline: {headline}
   - Subheadline explaining value proposition
   - Primary CTA button
   - Hero image or video

2. Features Section:
   - Highlight {number_of_features} key features
   - Use icons and brief descriptions

3. Benefits Section:
   - Explain how it solves {main_problem}
   - Include social proof or testimonials

4. Pricing Section (if applicable):
   - {pricing_structure}

5. Call-to-Action Section:
   - Strong CTA with {cta_text}
   - Contact form or sign-up form

Design Requirements:
- Modern, clean design
- {color_scheme} color scheme
- Smooth animations and transitions
- Mobile-first responsive design
- Fast loading performance

Technical Stack: {tech_stack}''',
      placeholders: [
        'product_or_service',
        'target_audience',
        'headline',
        'number_of_features',
        'main_problem',
        'pricing_structure',
        'cta_text',
        'color_scheme',
        'tech_stack',
      ],
    ),

    // Mobile Development Templates
    PromptTemplate(
      id: 'mobile_todo_app',
      name: 'Task Management App',
      description: 'Create a feature-rich mobile task management application',
      category: PromptCategory.mobileDevelopment,
      templateContent: '''Create a mobile task management app for {platform}.

Core Features:
- Add, edit, and delete tasks
- Mark tasks as complete/incomplete
- Categorize tasks with {category_types}
- Set due dates and reminders
- Priority levels (high, medium, low)

UI Requirements:
- Clean, intuitive interface
- Swipe gestures for quick actions
- Visual indicators for task status
- {theme_preference} theme support

Data Management:
- Local storage using {storage_solution}
- Offline-first approach
- Data sync capabilities (optional)

Additional Features:
{additional_features}

Technical Stack:
- Platform: {platform}
- State Management: {state_management}
- Navigation: {navigation_solution}

The app should follow {design_guidelines} design guidelines.''',
      placeholders: [
        'platform',
        'category_types',
        'theme_preference',
        'storage_solution',
        'additional_features',
        'state_management',
        'navigation_solution',
        'design_guidelines',
      ],
    ),

    // Backend Templates
    PromptTemplate(
      id: 'backend_rest_api',
      name: 'RESTful API',
      description: 'Create a complete REST API with authentication',
      category: PromptCategory.backend,
      templateContent: '''Create a RESTful API for {api_purpose}.

Endpoints Required:
{endpoints_list}

Authentication & Authorization:
- Implement {auth_method} authentication
- Role-based access control for {user_roles}
- JWT token management with refresh tokens

Data Models:
{data_models}

Technical Requirements:
- Framework: {framework}
- Database: {database}
- Validation using {validation_library}
- Error handling with proper HTTP status codes
- API documentation using {documentation_tool}
- Rate limiting: {rate_limit}
- CORS configuration

Security Measures:
- Input sanitization
- SQL injection prevention
- XSS protection
- {additional_security}

Testing:
- Unit tests for all endpoints
- Integration tests for critical flows
- {test_coverage}% minimum code coverage''',
      placeholders: [
        'api_purpose',
        'endpoints_list',
        'auth_method',
        'user_roles',
        'data_models',
        'framework',
        'database',
        'validation_library',
        'documentation_tool',
        'rate_limit',
        'additional_security',
        'test_coverage',
      ],
    ),

    // UI Design Templates
    PromptTemplate(
      id: 'ui_design_system',
      name: 'Design System',
      description: 'Create a comprehensive design system for consistency',
      category: PromptCategory.uiDesign,
      templateContent: '''Create a design system for {project_name}.

Brand Identity:
- Primary Color: {primary_color}
- Secondary Colors: {secondary_colors}
- Typography: {font_families}
- Logo and Icon Style: {icon_style}

Components to Include:
1. Buttons (primary, secondary, outlined, text)
2. Input fields (text, email, password, textarea)
3. Cards and containers
4. Navigation (header, sidebar, breadcrumbs)
5. Modals and dialogs
6. Tables and data displays
7. Forms and form validation
8. {additional_components}

Layout System:
- Grid system: {grid_columns} columns
- Spacing scale: {spacing_scale}
- Breakpoints: {breakpoints}

Interaction States:
- Hover, active, focus, disabled states for all interactive elements
- Loading states and skeletons
- Error states and validation messages

Accessibility:
- WCAG {wcag_level} compliance
- Keyboard navigation
- Screen reader support
- Color contrast ratios

Documentation:
- Component usage guidelines
- Code examples for {tech_stack}
- Design tokens and variables''',
      placeholders: [
        'project_name',
        'primary_color',
        'secondary_colors',
        'font_families',
        'icon_style',
        'additional_components',
        'grid_columns',
        'spacing_scale',
        'breakpoints',
        'wcag_level',
        'tech_stack',
      ],
    ),

    // Debugging Templates
    PromptTemplate(
      id: 'debug_issue',
      name: 'Debug Code Issue',
      description: 'Systematic approach to debugging a specific issue',
      category: PromptCategory.debugging,
      templateContent: '''I'm experiencing an issue with {component_or_feature}.

Problem Description:
{detailed_problem_description}

Expected Behavior:
{expected_behavior}

Actual Behavior:
{actual_behavior}

Error Messages (if any):
{error_messages}

Code Context:
- File: {file_path}
- Function/Method: {function_name}
- Tech Stack: {tech_stack}

Steps to Reproduce:
1. {step_1}
2. {step_2}
3. {step_3}

Environment:
- {environment_details}

What I've Tried:
{attempted_solutions}

Please help me:
1. Identify the root cause of the issue
2. Provide a step-by-step solution
3. Explain why the error occurred
4. Suggest best practices to prevent similar issues''',
      placeholders: [
        'component_or_feature',
        'detailed_problem_description',
        'expected_behavior',
        'actual_behavior',
        'error_messages',
        'file_path',
        'function_name',
        'tech_stack',
        'step_1',
        'step_2',
        'step_3',
        'environment_details',
        'attempted_solutions',
      ],
    ),

    // Code Refactoring Templates
    PromptTemplate(
      id: 'refactor_code',
      name: 'Code Refactoring',
      description: 'Improve code quality and maintainability',
      category: PromptCategory.codeRefactoring,
      templateContent: '''Refactor the following {code_type} to improve {improvement_goals}.

Current Code Context:
- Purpose: {code_purpose}
- Language/Framework: {language_framework}
- Current Issues: {current_issues}

Refactoring Goals:
1. {goal_1}
2. {goal_2}
3. {goal_3}

Constraints:
- {constraints}

Best Practices to Apply:
- {best_practices}

Please provide:
1. Analysis of current code structure
2. Refactored code with explanations
3. Benefits of the refactoring
4. Any potential risks or considerations
5. Testing recommendations

Focus on:
- Code readability and maintainability
- Performance optimization where applicable
- Following {coding_standards} standards
- Reducing complexity and technical debt''',
      placeholders: [
        'code_type',
        'improvement_goals',
        'code_purpose',
        'language_framework',
        'current_issues',
        'goal_1',
        'goal_2',
        'goal_3',
        'constraints',
        'best_practices',
        'coding_standards',
      ],
    ),

    // Documentation Templates
    PromptTemplate(
      id: 'api_documentation',
      name: 'API Documentation',
      description: 'Create comprehensive API documentation',
      category: PromptCategory.documentation,
      templateContent: '''Create comprehensive API documentation for {api_name}.

Overview:
- API Purpose: {api_purpose}
- Base URL: {base_url}
- Version: {version}
- Authentication: {auth_type}

Endpoints to Document:
{endpoints_list}

For Each Endpoint Include:
1. HTTP Method and Path
2. Description and use case
3. Authentication requirements
4. Request parameters (path, query, body)
5. Request example with sample data
6. Response format and status codes
7. Response example
8. Error responses and codes
9. Rate limiting information

Additional Sections:
- Authentication guide
- Error handling conventions
- Pagination details (if applicable)
- Filtering and sorting options
- Code examples in {programming_languages}
- Common use cases and tutorials

Format: {documentation_format}

Make the documentation:
- Clear and easy to understand
- Include practical examples
- Developer-friendly
- Complete and accurate''',
      placeholders: [
        'api_name',
        'api_purpose',
        'base_url',
        'version',
        'auth_type',
        'endpoints_list',
        'programming_languages',
        'documentation_format',
      ],
    ),

    // Testing Templates
    PromptTemplate(
      id: 'test_suite',
      name: 'Test Suite Creation',
      description: 'Create comprehensive tests for your application',
      category: PromptCategory.testing,
      templateContent: '''Create a comprehensive test suite for {component_or_feature}.

Component Details:
- Type: {component_type}
- Technology: {tech_stack}
- Testing Framework: {testing_framework}

Test Types Required:
1. Unit Tests
   - Test individual functions/methods
   - Cover edge cases and error scenarios
   - {unit_test_specifics}

2. Integration Tests
   - Test component interactions
   - API endpoint testing
   - {integration_test_specifics}

3. {additional_test_type}
   - {additional_test_details}

Test Coverage Goals:
- Minimum {coverage_percentage}% code coverage
- All critical paths tested
- Error handling validated

Scenarios to Test:
{test_scenarios}

Mock Data Requirements:
{mock_data_description}

Please provide:
1. Complete test file structure
2. Setup and teardown procedures
3. Test cases with descriptions
4. Assertions and expected results
5. Mocking strategies where needed
6. Tips for maintaining tests''',
      placeholders: [
        'component_or_feature',
        'component_type',
        'tech_stack',
        'testing_framework',
        'unit_test_specifics',
        'integration_test_specifics',
        'additional_test_type',
        'additional_test_details',
        'coverage_percentage',
        'test_scenarios',
        'mock_data_description',
      ],
    ),
  ];
}