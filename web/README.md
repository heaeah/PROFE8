# Dessert Catering App

A Flutter mobile application for dessert catering services, featuring menu browsing, order placement, and gallery viewing capabilities.

## Project Structure

This Flutter project is organized into the following folders and files:

\`\`\`
lib/
├── main.dart                    # App entry point and main navigation
├── models/                      # Data models
│   └── dessert.dart            # Dessert data model
├── views/                       # Screen/page widgets
│   ├── home_page.dart          # Home screen with welcome and counter
│   ├── menu_page.dart          # Menu browsing screen
│   ├── order_page.dart         # Order placement screen
│   └── gallery_page.dart       # Image gallery screen
├── widgets/                     # Reusable custom widgets
│   ├── custom_button.dart      # Custom catering button widget
│   ├── dessert_card.dart       # Dessert display card widget
│   └── order_form_section.dart # Order form components
└── services/                    # Business logic and services
    └── dessert_service.dart    # Dessert data management
\`\`\`

## Widget Tree Hierarchy

The app follows a hierarchical widget structure as shown below:

\`\`\`
DessertCateringApp (MaterialApp)
└── MainNavigationPage (StatefulWidget)
    ├── Scaffold
    │   ├── body: IndexedStack
    │   │   ├── HomePage (StatefulWidget)
    │   │   │   └── Scaffold
    │   │   │       ├── AppBar
    │   │   │       └── Center
    │   │   │           └── Column
    │   │   │               ├── Icon
    │   │   │               ├── Text (Welcome)
    │   │   │               ├── Text (Order Count)
    │   │   │               └── ElevatedButton
    │   │   ├── MenuPage (StatelessWidget)
    │   │   │   └── Scaffold
    │   │   │       ├── AppBar
    │   │   │       └── Padding
    │   │   │           └── Column
    │   │   │               ├── CustomCateringButton (Cakes)
    │   │   │               └── CustomCateringButton (Pastries)
    │   │   └── OrderPage (StatefulWidget)
    │   │       └── Scaffold
    │   │           ├── AppBar
    │   │           └── Padding
    │   │               └── Column
    │   │                   ├── DropdownButton
    │   │                   ├── CupertinoPicker
    │   │                   ├── ListTile (Date)
    │   │                   └── CustomCateringButton
    │   ├── bottomNavigationBar: BottomNavigationBar
    │   └── drawer: Drawer
    │       └── ListView
    │           ├── DrawerHeader
    │           └── ListTile (multiple)
\`\`\`

## Features

- **Home Page**: Welcome screen with order counter functionality
- **Menu Page**: Browse available dessert categories (Cakes, Pastries)
- **Order Page**: Place orders with date selection and quantity picker
- **Gallery Page**: View dessert images in a staggered grid layout
- **Navigation**: Both bottom navigation bar and drawer menu for easy access

## Technical Implementation

### State Management
- Uses StatefulWidget for pages requiring state (HomePage, OrderPage)
- StatelessWidget for static content (MenuPage, GalleryPage)

### Custom Widgets
- **CustomCateringButton**: Reusable button component with customizable text and actions
- **DessertCard**: Display component for dessert information
- **OrderFormSection**: Modular form components for order placement

### Design Patterns
- **Material Design**: Consistent Material Design components throughout
- **Cupertino Widgets**: iOS-style picker for enhanced user experience
- **Responsive Layout**: Flexible layouts that adapt to different screen sizes

### Third-Party Packages
- `flutter_staggered_grid_view: ^0.6.2` - For creating dynamic grid layouts in the gallery

## Why This Structure?

The project is organized this way to promote:

1. **Separation of Concerns**: Models, views, widgets, and services are clearly separated
2. **Reusability**: Custom widgets can be used across multiple screens
3. **Maintainability**: Clear folder structure makes it easy to locate and modify code
4. **Scalability**: New features can be easily added following the established patterns
5. **Code Organization**: Related functionality is grouped together logically

## Getting Started

1. Ensure Flutter is installed on your system
2. Clone this repository
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the application

## Dependencies

- Flutter SDK
- flutter_staggered_grid_view: ^0.6.2

---

*This project demonstrates Flutter development best practices including widget composition, state management, custom components, and proper project organization.*
