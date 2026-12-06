import 'package:market/market.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/networke/cache/shared_prefs.dart';
import 'package:market/core/observer.dart';
import 'package:market/features/auth/logic/auth_cubit/auth_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://aqqrybhyrojcmevysyqf.supabase.co',
    publishableKey: 'sb_publishable_xNayU9echW9MG3FnTndi5A_UXwegr6M',
  );
  await SharedPrefs.init();
  final authCubit = AuthCubit();
  await authCubit.initializeGoogleSignIn();
  Bloc.observer = AppBlocObserver();
  runApp(
    Market(
      authCubit: authCubit,
    ),
  );
}
