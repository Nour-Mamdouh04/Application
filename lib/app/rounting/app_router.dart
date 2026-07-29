import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:velora/app/contracts/products_use_case.dart';
import 'package:velora/app/rounting/routes.dart';
import 'package:velora/injection_container.dart';
import 'package:velora/presentation/cubit/categories_cubit.dart';
import 'package:velora/presentation/cubit/home_cubit.dart';
import 'package:velora/presentation/screens/cart_page.dart';
import 'package:velora/presentation/screens/home_page.dart';
import 'package:velora/presentation/screens/login_page.dart';
import 'package:velora/presentation/screens/product_details_screen.dart';
import 'package:velora/presentation/screens/query_result.dart';
import 'package:velora/presentation/screens/settings_page.dart';
import 'package:velora/presentation/screens/sign_up.dart';
import 'package:velora/presentation/screens/verification_page.dart';
import 'package:velora/core/local_storage/base_local_storage.dart';
import 'package:velora/presentation/screens/onboarding_screen.dart';
import 'package:velora/presentation/screens/splash_screen.dart';

class AppRouter {
  static final appRouter = GoRouter(
    initialLocation: "/",

    routes: [
      GoRoute(
        path: "/",
        name: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: "/onboarding",
        name: Routes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),

      GoRoute(
        path: "/signUp",
        name: Routes.signUp,
        builder: (context, state) => const SignUp(),
      ),

      GoRoute(
        path: "/verify",
        name: Routes.verify,
        builder: (context, state) {
          final email = state.uri.queryParameters["email"];
          return VerificationPage(email: email ?? "");
        },
      ),

      GoRoute(
        path: "/login",
        name: Routes.login,
        builder: (context, state) => const MyHomePage(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<HomeCubit>()..getProducts()),

              BlocProvider(
                create: (_) => getIt<CategoriesCubit>()..getCategories(),
              ),
            ],
            child: HomePage(navigationShell: navigationShell),
          );
        },

        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/query",
                name: Routes.query,
                builder: (context, state) {
                  return QueryResult(
                    email: state.extra as String?,
                    localStorage: getIt<BaseLocalStorage>(),
                  );
                },
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/cart",
                name: Routes.cart,
                builder: (context, state) {
                  return const CartPage();
                },
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [
              GoRoute(
                path: "/settings",
                name: Routes.settings,
                builder: (context, state) {
                  return const SettingsPage();
                },
              ),
            ],
          ),
        ],
      ),

      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => HomeCubit(productsUseCase: getIt<ProductsUseCase>()),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: "/productDetailsScreen",
            name: Routes.productDetailsScreen,
            builder: (context, state) {
              return ProductDetailsScreen(id: state.uri.queryParameters["id"]!);
            },
          ),
        ],
      ),
    ],
  );
}
