import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:news_app/features/home/presenter/widgets/error_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewPage extends StatefulWidget {
  new({super.key, required this.url});
  String url;
  @override
  State<WebviewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebviewPage> {
  late WebViewController webviewController;
  int _progress = 0;
  bool _isLoading = true;
  WebResourceError? _error;

  @override
  void initState() {
    super.initState();
    webviewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() {
              _error = null;
              _isLoading = true;
              _progress = 0;
            });
          },
          onProgress: (progress) {
            setState(() {
              _progress = progress;
            });
          },
          onPageFinished: (url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame!) {
              setState(() {
                _error = error;
                _isLoading = false;
              });
            }
          },
          onHttpError: (HttpResponseError responseError) {
            final statusCode = responseError.response?.statusCode;
            if (statusCode != null && statusCode >= 500) {
              setState(() {
                _isLoading = false;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            if (_error == null) WebViewWidget(controller: webviewController),
            if (_error == null && _isLoading)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: LinearProgressIndicator(
                  value: _progress > 0 ? _progress / 100 : null,
                  minHeight: 3,
                ),
              ),
            if (_error != null)
              Column(
                children: [
                  ErrorAnimationWidget(title: _error!.description),
                  Bounceable(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: width / 2,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColors.neutral(context),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Back',
                        style: textTheme.bodyLarge?.copyWith(
                          color: AppColors.background(context),
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
