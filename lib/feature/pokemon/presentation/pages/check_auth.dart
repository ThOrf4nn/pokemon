import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riksa/feature/pokemon/presentation/pages/home_page.dart';
import 'package:riksa/feature/pokemon/presentation/pages/screen_1.dart';
import 'package:riksa/feature/products/presentation/provider/providers.dart';

class CheckAuth extends ConsumerWidget {
  const CheckAuth({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStateAsync = ref.watch(authStateProvider);
    return authStateAsync.when(
      data: (authState) {
        final session = authState.session;
        return Scaffold(
          body: session == null ? const ScreenOne() : const HomePage(),
        );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.blue)),
      ),
      error: (error, stack) => const Scaffold(
        body: Center(child: Text('Failed to read authentication state')),
      ),
    );
  }
}
