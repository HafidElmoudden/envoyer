import 'package:envoyer/services/api/other.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:flutter/material.dart';
import '../constants/colors.dart';

class TosScreen extends StatefulWidget {
  const TosScreen({super.key});

  @override
  State<TosScreen> createState() => _TosScreenState();
}

class _TosScreenState extends State<TosScreen> {
  Future<String>? tosText;
  @override
  void initState() {
    tosText = OtherApi.getTermsOfService();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      title: t(context).tos,
      child: Column(
        children: [
          FutureBuilder<String>(
            future: tosText,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(color: AppColor.black),
                );
              } else if (snapshot.hasData) {
                return Builder(
                  builder: (context) => Text(
                    snapshot.data!,
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 16, color: AppColor.blackText),
                  ),
                );
              } else if (snapshot.hasError) {
                return Text('${snapshot.error}');
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
