# Food Recipes App

A beautifully designed Flutter application for browsing and managing food recipes. Discover recipes from various cuisines, view detailed meal information, and save your favorite recipes.

## Features

- 🍽️ **Browse Recipes**: Explore a curated collection of food recipes organized by categories
- ❤️ **Favorites**: Save your favorite recipes for quick access
- 🔍 **Detailed Information**: View comprehensive meal details including ingredients and preparation methods
- 🎨 **Beautiful UI**: Modern Material Design interface with a custom red accent theme
- 📱 **Responsive Design**: Optimized for various screen sizes and orientations

## Project Structure

```
lib/
├── Data/              # Data storage and management
├── Models/            # Data models (categoryModel, MealsModel)
├── providers/         # Riverpod state management
├── Screens/           # App screens
│   ├── Homescreen.dart
│   ├── mealsCategory.dart
│   ├── meals.dart
│   ├── mealsDetails.dart
│   └── FavoriteScreen.dart
├── Widgets/           # Reusable UI components
└── main.dart          # App entry point
```

## Technologies Used

- **Flutter**: 3.9.0+
- **Riverpod**: ^3.1.0 - State management
- **Google Fonts**: ^7.0.0 - Custom typography
- **Material Design**: Modern UI components

## Getting Started

### Prerequisites
- Flutter SDK: 3.9.0 or higher
- Dart SDK: Latest version

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd foodrecepies
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Recipes Included

The app features 25+ popular recipes including:
- Indian cuisine: Masala Dosa, Chole Bhature, Dhokla, Hyderabadi Biryani, Paneer Butter Masala
- International dishes: Tacos, Sushi, Pad Thai, Paella, Hamburger
- Desserts and breads: Pancakes, Croissant, French Fries
- And many more!

## App Theme

- **Primary Color**: Deep Red (#B40B39)
- **Background**: Black
- **Font**: Lato (via Google Fonts)
- **Material Design Version**: 3

## License

This project is open source and available for educational purposes.

## Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Material Design 3](https://m3.material.io/)
