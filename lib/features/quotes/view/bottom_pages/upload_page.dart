import 'package:flutter/material.dart';
import 'package:quotesapp/custom_widget/custom_back_button.dart';

class UploadPage extends StatelessWidget {
  const UploadPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload'),
        leading: const CustomBackButton(iconColor: Colors.white),
      ),
      body: const Center(child: Text('Upload page')),
    );
  }
}
