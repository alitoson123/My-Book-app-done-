import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/search_books_cubit%20copy/newest_books_cubit.dart';
import 'package:my_book_app_revission/features/search/presentation/views/widgets/my_text_field.dart';
import 'package:my_book_app_revission/features/search/presentation/views/widgets/search_list_view.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          MyTextField(
            onSubmitted: (value) {
              BlocProvider.of<SearchBooksCubit>(context)
                  .fetchSearchBooksMethod(search: value);
            },
          ),
          Expanded(
            child: SearchListView(
              isSelected: false,
            ),
          ),
        ],
      ),
    );
  }
}
