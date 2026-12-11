import 'package:flutter/material.dart';
import '../../../app/routes/fade_route.dart';
import '../../../app/shell/app_shell.dart';
import '../../onboarding/data/onboarding_storage.dart';
import '../../onboarding/presentation/onboarding_page.dart';

class SplashPage extends StatefulWidget { const SplashPage({super.key}); @override State<SplashPage> createState() => _SplashPageState(); }
class _SplashPageState extends State<SplashPage> {
  @override void initState() { super.initState(); _initialize(); }
  Future<void> _initialize() async { await Future<void>.delayed(const Duration(milliseconds: 900)); final done = await OnboardingStorage.isDone(); if (!mounted) return; Navigator.of(context).pushReplacement(fadeRoute(done ? const AppShell() : const OnboardingPage())); }
  @override Widget build(BuildContext context) => Scaffold(body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.check_circle, size: 100, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 16), Text('Checko', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, color: Theme.of(context).colorScheme.primary))])));
}
