import 'package:daily_task/layer_fast/core/routes/routes_path.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/product_details_screen.dart';


class AppRoutes {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: RoutesPaths.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: RoutesPaths.productDetails,
        builder: (context, state) {
          final productName = state.extra as String? ?? 'Unknown Product';
          return ProductDetailsScreen(productName: productName);
        },
      ),
    ],
  );
}
