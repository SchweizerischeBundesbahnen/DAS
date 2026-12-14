import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/nav/app_expiration_guard.dart';
import 'package:app/nav/app_link_navigator.dart';
import 'package:app/nav/app_router.dart';
import 'package:app/nav/auth_guard.dart';
import 'package:app/theme/das_theme.dart';
import 'package:app/theme/font_size_view_model.dart';
import 'package:app/theme/theme_view_model.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:app/widgets/flavor_banner.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  final _appRouter = AppRouter(
    authGuard: AuthGuard(authenticator: DI.get()),
    appExpirationGuard: AppExpirationGuard(),
  );
  late AppLinkNavigator _appLinkNavigator;

  @override
  void initState() {
    super.initState();
    _appLinkNavigator = AppLinkNavigator(appLinksManager: DI.get(), router: _appRouter)..observe();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    DI.get<AppLifecycleViewModel>().updateState(state);
  }

  @override
  void dispose() {
    _appLinkNavigator.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => ThemeViewModel(), dispose: (context, vm) => vm.dispose()),
        Provider(
          create: (_) => FontSizeViewModel(userSettings: DI.get()),
          dispose: (context, vm) => vm.dispose(),
        ),
      ],
      builder: (context, _) => FlavorBanner(
        flavor: DI.get(),
        child: _materialApp(context),
      ),
    );
  }

  Widget _materialApp(BuildContext context) {
    WakelockPlus.disable();
    final fontSizeViewModel = context.read<FontSizeViewModel>();
    return StreamBuilder(
      initialData: fontSizeViewModel.fontSizeValue,
      stream: fontSizeViewModel.fontSize,
      builder: (context, fontSizeSnapshot) {
        final fontSize = fontSizeSnapshot.requireData;
        return StreamBuilder(
          initialData: ThemeViewModel.defaultMode,
          stream: context.read<ThemeViewModel>().themeMode,
          builder: (context, snapshot) {
            final themeMode = snapshot.requireData;
            return MaterialApp.router(
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: .noScaling),
                  child: child!,
                );
              },
              themeMode: themeMode,
              theme: DASTheme.light(fontSize: fontSize),
              darkTheme: DASTheme.dark(fontSize: fontSize),
              localizationsDelegates: localizationDelegates,
              supportedLocales: supportedLocales,
              localeResolutionCallback: defaultLocale,
              routerConfig: _appRouter.config(),
              debugShowCheckedModeBanner: false,
            );
          },
        );
      },
    );
  }
}
