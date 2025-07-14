import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/feature_books_cubit/feature_books_cubit.dart';
import 'package:my_book_app_revission/features/home/presentation/view_model/feature_books_cubit/feature_books_states.dart';
import 'package:my_book_app_revission/features/newest_book_more_details/presentation/views/newest_book_more_details.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/my_container.dart';

class FeatureListView extends StatelessWidget {
  const FeatureListView({super.key, this.myHeight = 250});
  final double myHeight;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeatureBooksCubit, FeatureBooksStates>(
      builder: (context, state) {
        if (state is successFeatureBooksState) {
          return SizedBox(
            height: myHeight,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.booksList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => NewestBookMoreDetails(
                                      books: state.booksList[index],
                                    )));
                      },
                      child: MyContainer(
                        books: state.booksList[index],
                      )),
                );
              },
            ),
          );
        } else if (state is failureFeatureBooksState) {
          return Text('${state.errorMessage}');
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
