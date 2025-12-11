import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instagram_clone/features/core/router/app_router.dart';

// Fungsi utama yang akan dipanggil oleh Entry Points (Dev/Prod)
Future<void> mainCommon(String envFile) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load Environment Variables sesuai parameter
  await dotenv.load(fileName: envFile);

  runApp(
    const ProviderScope(
      child: InstagramCloneApp(),
    ),
  );
}

class InstagramCloneApp extends ConsumerWidget {
  const InstagramCloneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    
    // Mengambil nama environment untuk ditampilkan (Debug purpose)
    // final envName = dotenv.env['ENV_NAME'] ?? 'UNKNOWN'; 

    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      title: 'Instagram Clone',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
    );
  }
}