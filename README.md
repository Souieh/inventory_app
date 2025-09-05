# 📦 Inventory App v2.0

A comprehensive and secure Flutter-based inventory management application with advanced multi-database support.  
Supports both **Arabic and English**, and works seamlessly across **all major platforms** including Android, iOS, Linux, Windows, and macOS.

## 🆕 What's New in v2.0

- **🔐 Multi-Database Support**: Create and manage multiple inventory databases
- **🛡️ Enhanced Security**: Secure database initialization with admin credentials
- **🎨 Animated Splash Screen**: Beautiful startup experience with smooth animations
- **📊 Paginated Data Tables**: Improved performance with pagination for large datasets
- **🔄 Database Management**: Easy switching between databases via settings
- **⚡ Performance Optimizations**: Faster loading and better user experience

## 🌍 Languages

- 🇸🇦 Arabic (العربية)
- 🇬🇧 English

## 🖥️ Platform Compatibility

| Platform | Supported |
| -------- | --------- |
| Android  | ✅        |
| iOS      | ✅        |
| Linux    | ✅        |
| Windows  | ✅        |
| macOS    | ✅        |

## 📱 Features

### 🔐 **Security & Database Management**
- **Multi-Database Support**: Create and manage multiple inventory databases
- **Secure Admin Setup**: Each database has its own admin credentials
- **Database Isolation**: Complete separation between different databases
- **Recovery Options**: Create new databases without losing existing ones

### 📊 **Inventory Management**
- **Agent Authentication**: Secure user management with role-based access
- **QR Code Scanning**: Scan and track locations and articles using barcode scanner
- **Paginated Data Tables**: Efficient handling of large datasets with pagination
- **Real-time Updates**: Live data synchronization across the app

### 📈 **Reporting & Export**
- **Excel Export**: Export inventory data to Excel files with formatting
- **Dashboard Analytics**: Visual charts and statistics for inventory insights
- **Data Visualization**: Pie charts and graphs for better data understanding

### 🎨 **User Experience**
- **Animated Splash Screen**: Beautiful startup experience with smooth animations
- **Modern UI Design**: Clean, intuitive interface with Material Design 3
- **Dual-Language Support**: Full Arabic and English localization
- **Responsive Design**: Optimized for all screen sizes and orientations

### 🛠️ **Developer Features**
- **Developer Mode**: Advanced features accessible via version tap
- **Dummy Data**: Test data generation for development and testing
- **Debug Tools**: Comprehensive debugging and testing utilities

## 🗄️ Database Management

### Creating Your First Database
1. **Launch the App**: On first launch, you'll see the database creation screen
2. **Set Database Name**: Choose a unique name for your inventory database
3. **Create Admin Account**: Set up admin credentials (code, name, password)
4. **Optional Dummy Data**: Choose to include sample data for testing
5. **Complete Setup**: Your database is ready to use!

### Managing Multiple Databases
- **Switch Databases**: Go to Settings → Database Management
- **Create New Database**: Use the "Create New Database" option
- **Database Isolation**: Each database is completely separate
- **Recovery**: If you lose access, create a new database without losing existing ones

### Security Features
- **Admin Credentials**: Each database has its own admin account
- **Data Isolation**: Databases cannot access each other's data
- **Secure Storage**: All credentials are securely stored locally
- **No Public Reset**: Removed insecure database reset functionality

## 🚀 Getting Started

### Prerequisites

- Flutter SDK ^3.8.0
- Dart SDK compatible with Flutter 3.8

### Installation

```bash
flutter pub get
flutter run

```

### 🧰 Dependencies Overview

| Package                     | Purpose                           |
| --------------------------- | --------------------------------- |
| provider                    | State management                  |
| sqflite                     | Local database                    |
| path_provider               | File system paths                 |
| qr_code_scanner_plus        | QR code scanning                  |
| shared_preferences          | Local key-value storage           |
| file_picker                 | Picking files                     |
| file_saver                  | Saving files                      |
| excel                       | Exporting data                    |
| intl & flutter_localization | Multilingual support              |
| mobile_scanner              | High-performance barcode scanning |
| pie_chart                   | Visual statistics                 |
| url_launcher                | Open URLs                         |

### 🧪 Testing

```bash
flutter test
```

### 🔧 Developer Mode

- Tap 7 times on the app version in settings/about within 10 seconds.
- Prompts for developer key.
- Unlocks debug/developer tools.

### 🖼️ Assets

assets/images/new-logo.png – App icon

assets/images/ – App images

### 📦 Build App Icons

```bash
flutter pub run flutter_launcher_icons
```

## 🔒 License

This project is licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).
