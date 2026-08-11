import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class BaseScaffold extends StatelessWidget {
  final Widget child;
  final Widget? endDrawer;
  final GlobalKey<ScaffoldState>? scaffoldKey;

  const BaseScaffold({
    super.key,
    required this.child,
    this.endDrawer,
    this.scaffoldKey,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Listen to theme changes
    return Scaffold(
      key: scaffoldKey,
      endDrawer: endDrawer,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(child: SingleChildScrollView(child: child)),
      ),
    );
  }
}
