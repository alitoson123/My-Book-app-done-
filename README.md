# My Book App

A Flutter app for finding books through the Google Books API, with working search.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white) ![Bloc](https://img.shields.io/badge/State-Bloc%2FCubit-5A45FF)

I built this as a second pass at the same idea as [my_books_app](https://github.com/alitoson123/my_books_app), to practise the MVVM structure from scratch and add search.

## Features

- Featured and newest books on the home screen
- Search by any keyword
- A details page with book information and a preview link
- Animated splash screen

## Project structure

```text
lib/
├── core/        API helper, failures, constants
└── features/    home, search, newest_book_more_details, splash
```

Repositories return `Either<Failure, List<BookModel>>`, and separate Cubits handle featured books, newest books and search.

## Tech stack

Flutter · Bloc/Cubit · Dio · dartz · equatable · url_launcher · animated_text_kit

## Getting started

You need the Flutter SDK (Dart 3.6.2 or newer) and an Android or iOS device or emulator.

```bash
git clone https://github.com/alitoson123/My-Book-app-done-.git
cd My-Book-app-done-
flutter pub get
flutter run
```

## Author

**Ali Toson**, Flutter developer · [Portfolio](https://ali-toson.vercel.app) · [LinkedIn](https://www.linkedin.com/in/ali-toson/) · [GitHub](https://github.com/alitoson123)
