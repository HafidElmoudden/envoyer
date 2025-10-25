import 'package:envoyer/services/api/other.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/logo.dart';
import 'package:flutter/material.dart';
import '../constants/colors.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  Future<String>? aboutText;
  @override
  void initState() {
    aboutText = OtherApi.getAbout();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      title: t(context).about,
      child: Column(
        children: [
          const Logo(isBlack: true,),
          const SizedBox(height: 20),
          FutureBuilder<String>(
            future: aboutText,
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
