import 'package:fitness_tracker/util/responsive.dart';
import 'package:fitness_tracker/widgets/dashboard_widget.dart';
import 'package:fitness_tracker/widgets/side_menu_widget.dart';
import 'package:flutter/material.dart';

import '../widgets/summary_widget.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      drawer: !isDesktop 
      ? SizedBox(
        width: 250,
        child: SideMenuWidget(),
      ) : null,
      endDrawer: Responsive.isMobile(context) 
      ? SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: SummaryWidget(),
      ) : null,
      body: SafeArea(child: Row(
        children: [
          if(isDesktop)
            Expanded(child: SizedBox(
              child: SideMenuWidget(),
            ),
            flex: 2,
            ),
          Expanded(child: SizedBox(
            child: DashboardWidget(),
          ),
          flex: 7,
          ),
          if(isDesktop)
            Expanded(child: SizedBox(
              child:  SummaryWidget(),
            ),
            flex: 3,
            ),
        ],
      )),
    );
  }
}