import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/core/constant.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/search_books_cubit%20copy/newest_books_cubit.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/search_books_cubit%20copy/newest_books_states.dart';
import 'package:my_book_app_revission/features/newest_book_more_details/presentation/views/newest_book_more_details.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/newest_item.dart';

class SearchListView extends StatelessWidget {
  const SearchListView({super.key, this.isSelected = true});
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBooksCubit, SearchBooksStates>(
      builder: (context, state) {
        if (state is successSearchBooksState) {
          return ListView.builder(
            shrinkWrap: isSelected,
            /*Wrap its height to the total height of its children
                Without shrinkWrap, ListView tries to be as tall as possible */
            physics: isSelected
                ? NeverScrollableScrollPhysics()
                : AlwaysScrollableScrollPhysics(),
            /*
                  Not scroll on its own
                Let the outer SingleChildScrollView handle the scrolling
                   */
            padding: EdgeInsets.zero,
            itemCount: state.booksList.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => NewestBookMoreDetails(
                                  books: state.booksList[index],
                                )));
                  },
                  child: NewestItem(books: state.booksList[index]));
            },
          );
        } else if (state is failureSearchBooksState) {
          return Text('${state.errorMessage}');
        } else if (state is loadingSearchBooksState) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return Center(
            child: Text(
              'Please search for books',
              style: style().textStyle20(),
            ),
          );
        }
      },
    );
  }
}
