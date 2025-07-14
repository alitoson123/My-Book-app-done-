import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/data/repo/home_repo_impl.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/feature_books_cubit/feature_books_cubit.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/newest_books_cubit/newest_books_cubit.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/search_books_cubit%20copy/newest_books_cubit.dart';
import 'package:my_book_app_revission/features/splash/presentation/views/splash_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FeatureBooksCubit(
            HomeRepoImpl(),
          )..fetchFeatureBooksMethod(),
        ),
        BlocProvider(
          create: (context) => NewestBooksCubit(
            HomeRepoImpl(),
          )..fetchNewestBooksMethod(),
        ),
        BlocProvider(
          create: (context) => SearchBooksCubit(
            HomeRepoImpl(),
          )
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashView(),
      ),
    );
  }
}
