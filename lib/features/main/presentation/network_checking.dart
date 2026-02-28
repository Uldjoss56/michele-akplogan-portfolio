import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio_michele_akplogan/core/provider/connexion_provider.dart';
import 'main_screen.dart';

class NetworkChecking extends ConsumerWidget {
  const NetworkChecking({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(connectivityProvider);

    /// Équivalent BlocListener
    ref.listen(connectivityProvider, (previous, next) {
      if (next is ConnectivitySuccess) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Internet Connected')));
      } else if (next is ConnectivityFailure) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Internet Lost')));
      }
    });

    /// Équivalent BlocBuilder
    if (state is ConnectivitySuccess) {
      return const MainScreen();
    } else if (state is ConnectivityFailure) {
      return const MainScreen(); // NoConnectionError()
    } else {
      return const MainScreen();
    }
  }
}

class NoConnectionError extends StatelessWidget {
  const NoConnectionError({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // LoadingAnimationWidget.staggeredDotsWave(
            //     color: primaryColor, size: 50.0),
            // SizedBox(height: 3.h),
            Text("Connection failed!"),
          ],
        ),
      ),
    );
  }
}
