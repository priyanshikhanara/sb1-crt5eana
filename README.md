# Paper Generator App

A comprehensive Flutter application for creating and managing educational papers with advanced question management and PDF generation capabilities.

## Features

### Dashboard
- **Create Papers**: Generate new papers with different types
- **My Papers**: View and manage your created papers
- **Ready Made Papers**: Use pre-built templates
- **Trending Papers**: Discover popular papers
- **Browse Questions**: Search through question bank
- **Create Questions**: Add new questions to the bank
- **My Questions**: Manage your created questions
- **History**: View recent activity
- **Recent Questions**: Quick access to recently used questions
- **Quick Access**: Fast navigation to common features
- **Notifications Slider**: Real-time notifications

### Paper Generation Flow
1. **Paper Type Selection**: Choose from various paper types
   - Unit Test
   - Periodic Test
   - MCQ Test
   - Mixed Test
   - Half Yearly
   - Yearly
   - Preboard
   - MCQ Paper
   - Random Question Paper

2. **Class & Subject Selection**: Select target class and subject

3. **Chapter Selection**: Choose multiple chapters for the paper

4. **Question Selection**: Browse and select questions with advanced filtering
   - Filter by source (NCERT, PYQ, Important, Question Bank)
   - Filter by difficulty (Easy, Medium, Hard)
   - Filter by type (MCQ, Short Answer, Long Answer, etc.)
   - Search functionality
   - Bulk selection options

5. **Paper Editor**: Edit, shuffle, and organize questions
   - Drag and drop reordering
   - Question editing
   - Shuffle functionality
   - Add/remove questions

6. **Header Editor**: Customize paper header
   - Upload logo
   - Set title and subtitle
   - Institution details
   - Date and duration
   - Instructions

7. **PDF Preview**: Preview and generate final paper
   - Real-time preview
   - Page count estimation
   - PDF generation
   - DOC generation
   - Download functionality

## Technology Stack

- **Framework**: Flutter 3.0+
- **State Management**: Provider
- **Navigation**: Go Router
- **PDF Generation**: pdf package
- **Image Handling**: image_picker
- **Local Storage**: SharedPreferences, SQLite
- **UI Components**: Material Design 3
- **Icons**: Lucide React Native
- **Charts**: fl_chart
- **Animations**: Lottie

## Getting Started

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart SDK 2.19 or higher
- Android Studio / VS Code
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd paper_generator_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── paper.dart
│   └── question.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── paper_provider.dart
│   ├── question_provider.dart
│   └── notification_provider.dart
├── screens/                  # UI screens
│   ├── dashboard/
│   ├── auth/
│   ├── papers/
│   ├── questions/
│   ├── profile/
│   ├── notifications/
│   └── paper_generation/
├── widgets/                  # Reusable widgets
│   └── dashboard/
├── routes/                   # Navigation
│   └── app_router.dart
└── utils/                    # Utilities
    └── theme.dart
```

## Key Features

### Advanced Question Management
- **Multiple Question Types**: MCQ, Short Answer, Long Answer, Very Short Answer, Fill in the Blanks, True/False, Match the Following, Numerical
- **Difficulty Levels**: Easy, Medium, Hard
- **Source Classification**: NCERT, Previous Year Questions, Important, Question Bank, Custom
- **Bulk Operations**: Select all, clear all, bulk editing
- **Advanced Filtering**: By type, difficulty, source, search query

### Paper Generation
- **Multiple Paper Types**: Support for various examination types
- **Flexible Chapter Selection**: Choose multiple chapters
- **Question Shuffling**: Randomize question order
- **Header Customization**: Logo, title, institution details
- **PDF/DOC Generation**: Export in multiple formats

### User Experience
- **Modern UI**: Material Design 3 with custom theme
- **Responsive Design**: Works on all screen sizes
- **Dark/Light Theme**: Automatic theme switching
- **Smooth Navigation**: Go Router for seamless navigation
- **Real-time Updates**: Live preview and statistics

### Data Management
- **Local Storage**: SQLite for offline data
- **State Management**: Provider for reactive UI
- **Mock Data**: Sample data for demonstration
- **Error Handling**: Comprehensive error management

## Configuration

### Theme Customization
Edit `lib/utils/theme.dart` to customize:
- Primary colors
- Typography
- Component styles
- Dark/light theme variants

### Mock Data
Update providers to include your own data:
- `lib/providers/auth_provider.dart`
- `lib/providers/paper_provider.dart`
- `lib/providers/question_provider.dart`

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue on GitHub or contact the development team.

## Roadmap

- [ ] Cloud synchronization
- [ ] Advanced analytics
- [ ] Collaborative editing
- [ ] AI-powered question generation
- [ ] Mobile app store deployment
- [ ] Web version
- [ ] API integration
- [ ] Multi-language support