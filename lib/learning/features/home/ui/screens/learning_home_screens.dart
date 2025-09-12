import 'package:flutter/material.dart';

class LearningHomeScreens extends StatefulWidget {
  const LearningHomeScreens({super.key});

  @override
  State<LearningHomeScreens> createState() => _LearningHomeScreensState();
}

class _LearningHomeScreensState extends State<LearningHomeScreens>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final tabs = ["All", "Home", "Favorite"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // rebuild on tab change
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const tabHeight = 40.0;

    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: List.generate(tabs.length, (index) {
                final bool isSelected = _tabController.index == index;
                return Expanded(  // screen width অনুযায়ী adjust
                  child: GestureDetector(
                    onTap: () {
                      _tabController.animateTo(index);
                    },
                    child: Container(
                      height: tabHeight,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Center(
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: tabs
                  .map((tab) => Center(child: Text("$tab Screen")))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
