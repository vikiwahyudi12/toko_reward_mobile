import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/di/service_locator.dart';
import 'features/menu/presentation/hadiah_cubit/hadiah_cubit.dart';
import 'features/menu/presentation/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await setupLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HadiahCubit>()..fetchDaftarHadiah(),
      child: const MaterialApp(
        title: 'Toko Reward',
        home: HomePage(),
      ),
    );
  }
}
