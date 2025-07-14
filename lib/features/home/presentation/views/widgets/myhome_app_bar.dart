import 'package:flutter/material.dart';
import 'package:my_book_app_revission/features/search/presentation/views/search_view.dart';

class MyhomeAppBar extends StatelessWidget {
  const MyhomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, right: 10, left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/Images/Flux_Dev_Create_a_standalone_logo_for_My_Books_featuring_bold__2.jpg',
            width: 85,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => SearchView()));
            },
            child: Icon(
              Icons.search,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}
