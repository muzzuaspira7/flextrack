import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/supabase_config.dart';
import 'features/auth/screens/auth_screen.dart';
import 'features/nutrition/bloc/nutrition_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await SupabaseConfig.initialize();
  } catch (_) {
    // Allows preview and offline running without live Supabase credentials
  }

  runApp(const FlexTrackApp());
}

class FlexTrackApp extends StatelessWidget {
  const FlexTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NutritionBloc>(
          create: (context) => NutritionBloc()..add(LoadNutritionEntries()),
        ),
      ],
      child: MaterialApp(
        title: 'FlexTrack',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AuthScreen(),
      ),
    );
  }
}
