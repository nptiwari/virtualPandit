import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/pandits/providers/pandit_provider.dart';
import 'features/booking/providers/booking_provider.dart';
import 'features/mantras/providers/mantra_provider.dart';
import 'navigation/app_router.dart';

void main() {
  runApp(const VirtualPanditApp());
}

class VirtualPanditApp extends StatelessWidget {
  const VirtualPanditApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PanditProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => MantraProvider()),
      ],
      child: MaterialApp.router(
        title: 'VirtualPandit',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}
