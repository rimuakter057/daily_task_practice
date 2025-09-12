import 'package:flutter/material.dart';

import 'layer_fast/core/routes/routes.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GoRouter Updated Names',
      debugShowCheckedModeBanner: false,
      routerConfig: AppRoutes.router,
    );
  }
  }
