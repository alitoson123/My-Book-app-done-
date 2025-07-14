import 'package:flutter/material.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/myhome_app_bar.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/feature_list_view.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/newest_list_view.dart';
import 'package:my_book_app_revission/features/home/presentation/views/widgets/newest_text.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        /*
        To allow both a horizontal and a vertical ListView to scroll as part of a single scrollable page
         */
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyhomeAppBar(),
            FeatureListView(),
            NewestText(),
            NewestListView(),
          ],
        ),
      ),
    );
  }
}
