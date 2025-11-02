# AI Prompt Generator App

A comprehensive Flutter application that generates high-quality prompts for AI development tools using Firebase AI and the Gemini API.

## 🌟 Features

### Core Functionality
- **Smart Prompt Generation**: Generate context-aware prompts based on your requirements
- **Prompt Enhancement**: Automatically enhance simple prompts with technical details
- **Multi-Category Support**: Web dev, mobile dev, UI design, backend, debugging, and more
- **Complexity Levels**: Simple, intermediate, and complex prompt generation
- **Context-Aware**: Include project type, tech stack, design preferences, and more

### Advanced Features
- **Prompt Library**: Save and organize your generated prompts
- **Template System**: Pre-built templates for common development scenarios
- **Search & Filter**: Quickly find saved prompts by category or keywords
- **Favorites**: Mark important prompts for quick access
- **Improvement Suggestions**: Get AI-powered suggestions to enhance your prompts
- **Debugging Assistant**: Get help debugging prompts that don't work well

## 📋 Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Firebase project with Firebase AI enabled
- Google AI API key for Gemini

## 🚀 Setup Instructions

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd ai_prompt_generator
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Setup

#### Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or select an existing one
3. Enable Firebase AI in your project

#### Configure Firebase for Your App

**For Android:**
1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/`

**For iOS:**
1. Download `GoogleService-Info.plist` from Firebase Console
2. Place it in `ios/Runner/`

**For Web:**
1. Add Firebase configuration to `web/index.html`

#### Generate Firebase Options

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

This will create `lib/firebase_options.dart` automatically.

### 4. Enable Firebase AI

1. Go to Firebase Console → Your Project
2. Navigate to Build → Firebase AI
3. Enable the Gemini API
4. Note your API configuration

### 5. Update Gemini Model Name

In `lib/services/ai_service.dart`, update the model name if needed:

```dart
final model = FirebaseAI.googleAI().generativeModel(
  model: 'gemini-2.0-flash-exp', // Update this to your preferred model
  // ...
);
```

Available models:
- `gemini-2.0-flash-exp` (Recommended - Fast and efficient)
- `gemini-1.5-pro` (More capable but slower)
- `gemini-1.5-flash` (Fast with good quality)

### 6. Run the App

```bash
# Run on your connected device/emulator
flutter run

# Or for specific platforms
flutter run -d chrome      # Web
flutter run -d android     # Android
flutter run -d ios         # iOS
```

## 📱 App Structure

```
lib/
├── main.dart                       # App entry point
├── firebase_options.dart          # Firebase configuration (auto-generated)
├── models/
│   └── prompt_models.dart         # Data models
├── services/
│   ├── ai_service.dart            # Gemini AI integration
│   └── storage_service.dart       # Local storage
├── screens/
│   ├── home_screen.dart           # Main navigation
│   ├── prompt_generator_screen.dart  # Prompt generation UI
│   ├── prompt_library_screen.dart    # Saved prompts
│   └── prompt_templates_screen.dart  # Pre-built templates
└── data/
    └── template_data.dart         # Template definitions
```

## 🎯 How to Use

### Generate a Prompt

1. **Navigate to the Generate tab**
2. **Describe what you want to build** in the input field
3. **Select a category** (Web Dev, Mobile Dev, etc.)
4. **Choose complexity level** (Simple, Intermediate, Complex)
5. **(Optional) Add advanced context:**
   - Project type
   - Target audience
   - Tech stack
   - Design preferences
   - Security requirements
   - Custom knowledge
6. **Click "Generate Prompt"**

### Enhance a Basic Prompt

1. Enter a simple description
2. Click "Enhance" instead of "Generate"
3. The AI will add technical details and structure

### Use Templates

1. Navigate to the Templates tab
2. Browse available templates by category
3. Select a template
4. Fill in the placeholders
5. Generate your customized prompt

### Save & Organize

1. After generating a prompt, click the Save icon
2. View all saved prompts in the Library tab
3. Search, filter by category, or view favorites
4. Copy prompts to clipboard with one tap

## 🔑 Key Features Explained

### Prompt Categories

- **Web Development**: CRUD apps, dashboards, landing pages
- **Mobile Development**: iOS/Android apps, cross-platform solutions
- **UI Design**: Design systems, component libraries
- **Backend**: REST APIs, databases, authentication
- **Debugging**: Systematic debugging approaches
- **Code Refactoring**: Improve code quality
- **Documentation**: API docs, technical guides
- **Testing**: Unit tests, integration tests

### Complexity Levels

- **Simple**: Single-feature, straightforward implementations
- **Intermediate**: Multi-feature apps with some complexity
- **Complex**: Enterprise applications with multiple components

### Context Options

Provide additional context to generate more specific prompts:

- **Project Type**: Web app, mobile app, API, etc.
- **Target Audience**: End users, developers, businesses
- **Tech Stack**: Specific frameworks and tools
- **Constraints**: Performance, offline support, etc.
- **Design Preferences**: Material Design, dark mode, etc.
- **Security**: Authentication methods, encryption requirements
- **Custom Knowledge**: Project-specific guidelines

## 🎨 Best Practices

### For Best Results

1. **Be Specific**: Provide clear, detailed descriptions
2. **Use Context**: Add relevant technical requirements
3. **Break Down Complex Tasks**: Use intermediate steps
4. **Iterate**: Generate, test, and refine prompts
5. **Save Successful Prompts**: Build your prompt library

### Prompt Engineering Tips

Based on research from leading AI development platforms:

1. **Start with Architecture** (Bolt approach)
   - Define overall structure first
   - Add components incrementally

2. **Provide Examples** (Firebase Studio approach)
   - Show how users interact with the app
   - Include sample data

3. **Use Checkpoints** (Replit approach)
   - Break into testable steps
   - Validate each component

4. **Be Explicit** (v0 approach)
   - Specify what should/shouldn't change
   - Include technical details

5. **Add Context** (Lovable approach)
   - Include project guidelines
   - Define user personas

## 🛠️ Troubleshooting

### Common Issues

**Firebase AI not working:**
- Ensure Firebase AI is enabled in your Firebase project
- Check that your API key is valid
- Verify internet connection

**Prompts not saving:**
- Check app permissions
- Ensure SharedPreferences is working
- Try clearing app data and restarting

**Model not responding:**
- Verify your Gemini model name is correct
- Check Firebase AI quota limits
- Ensure proper error handling is in place

### Error Messages

**"Failed to generate prompt":**
- Check internet connection
- Verify Firebase configuration
- Check Gemini API rate limits

**"Error enhancing prompt":**
- Ensure the input prompt is not empty
- Check API quotas
- Verify model availability

## 📊 App Architecture

### State Management
- Uses Flutter's built-in `setState` for simplicity
- Consider upgrading to Riverpod or Bloc for larger apps

### Data Persistence
- Local storage via SharedPreferences
- JSON serialization for complex objects
- Future: Add cloud sync with Firestore

### AI Integration
- Firebase AI with Gemini API
- System instructions for consistent outputs
- Context-aware prompt generation

## 🔄 Future Enhancements

- [ ] Cloud sync for prompts across devices
- [ ] Prompt versioning and history
- [ ] Team collaboration features
- [ ] Export prompts as files
- [ ] Integration with popular AI tools
- [ ] Custom template creation
- [ ] Prompt analytics and success tracking
- [ ] Multi-language support

## 📝 Research References

This app incorporates best practices from:

1. **v0.app** - Text prompting and AI enhancement
2. **Lovable.dev** - Custom knowledge and context
3. **Bolt.new** - Effective prompting strategies
4. **Firebase Studio** - AI-powered development
5. **Replit** - Checkpoint-based development
6. **GitHub Copilot** - Prompt engineering principles

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Support

For issues and questions:
- Open an issue on GitHub
- Check the troubleshooting section
- Review Firebase AI documentation

---

**Built with ❤️ using Flutter and Firebase AI**
