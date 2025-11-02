// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// class WalmartCartWebView extends StatefulWidget {
//   final String cartUrl;
//
//   const WalmartCartWebView({Key? key, required this.cartUrl}) : super(key: key);
//
//   @override
//   State<WalmartCartWebView> createState() => _WalmartCartWebViewState();
// }
//
// class _WalmartCartWebViewState extends State<WalmartCartWebView> {
//   bool isLoading = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Walmart Cart'),
//       ),
//       body: Stack(
//         children: [
//           WebView(
//             initialUrl: widget.cartUrl,
//             javascriptMode: JavascriptMode.unrestricted,
//             onPageFinished: (finish) {
//               setState(() {
//                 isLoading = false;
//               });
//             },
//           ),
//           if (isLoading)
//             const Center(
//               child: CircularProgressIndicator(),
//             ),
//         ],
//       ),
//     );
//   }
// }