import 'package:flutter/material.dart';

class CustomTabSection extends StatelessWidget {
  final List<String> tabs;
  final List<Widget> views;

  const CustomTabSection({super.key, required this.tabs, required this.views});

  @override
  Widget build(BuildContext context) {
    if (tabs.length != views.length) {
      throw Exception("Tabs and Views must be same length");
    }

    return DefaultTabController(
      length: tabs.length,
      child: Column(
        children: [
          // 👇 TabBar only
          TabBar(
            indicatorColor: Colors.red,
            tabs: tabs.map((e) => Tab(text: e)).toList(),
            labelStyle: TextStyle(color: Colors.black),
          ),

          // 👇 Content
          Expanded(child: TabBarView(children: views)),
        ],
      ),
    );
  }
}
