
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:market/core/routing/router_generator.dart';
import 'package:market/core/theme/app_colors.dart';
import 'package:market/features/auth/logic/auth_cubit/auth_cubit.dart';
import 'package:market/features/favorite/logic/cubit/favorite_cubit.dart';
import 'package:material_ui/material_ui.dart';

class Market extends StatelessWidget {
  final AuthCubit authCubit;

  const Market({
    super.key,
    required this.authCubit,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(
            value: authCubit,
          ),
          BlocProvider(
            create: (_) => FavoriteCubit()..getFavorites(),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: RouterGenerator.router,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.kScaffoldColor,
          ),
          debugShowCheckedModeBanner: false,
          title: 'Market',
        ),
      ),
    );
  }
}
