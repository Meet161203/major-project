import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WishListNasdaqPage extends StatefulWidget {
  const WishListNasdaqPage({super.key});

  @override
  _WishListNasdaqPageState createState() => _WishListNasdaqPageState();
}

class _WishListNasdaqPageState extends State<WishListNasdaqPage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse("http://10.0.2.2:5000"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text("Local Website")),
      body: WebViewWidget(controller: _controller),
    );
  }
}
