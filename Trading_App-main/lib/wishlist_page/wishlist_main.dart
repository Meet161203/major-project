import 'package:flutter/material.dart';
import 'package:trading_app/common/custom_app_bar/ktabbar.dart';
import 'package:trading_app/constants/colors.dart';
import 'package:trading_app/wishlist_page/wishlist_nasdaq_page/wishlist_nasdaq.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WishListMain extends StatelessWidget {
  const WishListMain({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: DefaultTabController(
        length: 1, // Updated length since NSE is removed
        child: NestedScrollView(
          headerSliverBuilder: (_, isScrolled) {
            return [
              SliverAppBar(
                floating: false,
                automaticallyImplyLeading: false,
                pinned: true,
                expandedHeight: 80, // Increased height for better centering
                backgroundColor: dark ? Colors.black : TColor.white,
                flexibleSpace: Center( // Centers the text
                  child: Text(
                    'Prediction',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ),
            ];
          },
          body: const TabBarView(
            children: [
              WishListNasdaqPage(), // Only NASDAQ page now
            ],
          ),
        ),
      ),
    );
  }
}