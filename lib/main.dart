import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart'; // flutterfire configure 가 자동으로 만들어 주는 파일
import 'screens/people_screen.dart';
import 'services/me.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Me.load(); // 저장해 둔 내 이름 불러오기
  runApp(const NbbangApp());
}

class NbbangApp extends StatelessWidget {
  const NbbangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'N빵',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(), // 남색 테마 (lib/theme.dart)
      home: const PeopleScreen(),
    );
  }
}
