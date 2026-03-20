import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CrmScreen extends StatefulWidget {
  @override
  _CrmScreenState createState() => _CrmScreenState();
}

class _CrmScreenState extends State<CrmScreen> {

  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://tecomnet.net/TECOMNET/WebClient/Views/Account/Login.aspx'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(      
      body: WebViewWidget(controller: controller),
    );
  }
}