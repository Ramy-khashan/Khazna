import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../controller/receipt_bloc.dart';

class ReceiptScreen extends StatelessWidget {
  const ReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReceiptBloc, ReceiptState>(
      listenWhen: (previous, current) =>
          current.pdfUrl.isNotEmpty && previous.pdfUrl.isEmpty,
      listener: (context, state) {
        launchUrl(Uri.parse(state.pdfUrl), mode: LaunchMode.inAppBrowserView);
        RouterHandler.pop(context);
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: Text(
            AppStrings.receipt.trans,
            style: const TextStyle(color: Colors.white),
          ),
        ),
        body: BlocBuilder<ReceiptBloc, ReceiptState>(
          builder: (context, state) {
            switch (state.status) {
              case RequestStatus.failed:
                return Center(
                  child: Text(
                    state.error.trans,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              case RequestStatus.success when state.bytes != null:
                return InteractiveViewer(
                  maxScale: 5,
                  child: Center(child: Image.memory(state.bytes!)),
                );
              default:
                return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
