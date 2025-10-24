import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:url_launcher/url_launcher.dart';

class WebviewScreen extends StatefulWidget {
  final String? title;
  final String? url;

  const WebviewScreen({super.key, required this.title, required this.url});

  @override
  State<WebviewScreen> createState() => _WebviewScreenState();
}

class _WebviewScreenState extends State<WebviewScreen> {
  final ValueNotifier<bool> _showWebView = ValueNotifier(true);
  final ValueNotifier<bool> isLoading = ValueNotifier(true);

  late InAppWebViewController _webViewController;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          if (await _webViewController.canGoBack()) {
            _webViewController.goBack();
            return false;
          }
          return true;
        },
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              centerTitle: true,
              title: Text(widget.title ?? ""),
            ),
            body: ValueListenableBuilder<bool>(
                valueListenable: _showWebView,
                builder: (context, showWebView, child) {
                  return showWebView
                      ? Stack(
                          children: [
                            InAppWebView(
                              initialUrlRequest:
                                  URLRequest(url: WebUri(widget.url ?? "")),
                              initialSettings: InAppWebViewSettings(
                                userAgent:
                                    "Mozilla/5.0 (iPhone; CPU iPhone OS 14_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.0 Mobile/15E148 Safari/604.1",
                                useShouldOverrideUrlLoading: true,
                                javaScriptEnabled: true,
                                clearCache: true,
                                useHybridComposition: true,
                              ),
                              onWebViewCreated: (controller) {
                                _webViewController = controller;
                              },
                              onLoadStart: (controller, url) {
                                isLoading.value = true;
                              },
                              onLoadStop: (controller, url) async {
                                isLoading.value = false;
                                await controller.evaluateJavascript(source: """
                            if(document && document.body) {
                              document.body.style.backgroundColor = 'white';
                            }
                          """);
                              },
                              onProgressChanged: (controller, progress) {
                                if (progress == 100) isLoading.value = false;
                              },
                              shouldOverrideUrlLoading:
                                  (controller, navigationAction) async {
                                final uri = navigationAction.request.url!;
                                if (![
                                  "http",
                                  "https",
                                  "file",
                                  "chrome",
                                  "data",
                                  "javascript",
                                  "about",
                                ].contains(uri.scheme)) {
                                  if (await canLaunchUrl(uri)) {
                                    await launchUrl(uri,
                                        mode: LaunchMode.externalApplication);
                                    return NavigationActionPolicy.CANCEL;
                                  }
                                }
                                return NavigationActionPolicy.ALLOW;
                              },
                              onReceivedError: (controller, request, error) {
                                isLoading.value = false;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content:
                                          Text('Error: ${error.description}')),
                                );
                              },
                              onReceivedHttpError:
                                  (controller, request, response) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'HTTP error: ${response.reasonPhrase}')),
                                );
                              },
                            ),
                            ValueListenableBuilder<bool>(
                              valueListenable: isLoading,
                              builder: (context, loading, child) {
                                return loading
                                    ? Container(
                                        color: Colors.white,
                                        child: const Center(
                                          child: CupertinoActivityIndicator(),
                                        ),
                                      )
                                    : const SizedBox.shrink();
                              },
                            )
                          ],
                        )
                      : const Center(child: CupertinoActivityIndicator());
                })));
  }
}
