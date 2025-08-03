import 'package:flutter/material.dart';

class CustomScaffold extends StatefulWidget {
  const CustomScaffold({super.key, required this.body, this.appBar});
  final Widget body;
  final AppBar? appBar;
  @override
  State<CustomScaffold> createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: widget.appBar, body: widget.body);
  }
}
