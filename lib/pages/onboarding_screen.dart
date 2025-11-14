import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/components/role_selection_card.dart';
import 'package:a/pages/sign_up_screen.dart';
import 'package:a/user_role.dart';
import 'package:a/pages/sign_in_screen.dart';

@NowaGenerated()
class OnboardingScreen extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Icon(
                Icons.handshake_rounded,
                size: 100,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                'خدماتي',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Khidmati',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'ابدأ بكسب المال من خلال تقديم خدماتك',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Start earning by offering your services',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
              const Spacer(),
              RoleSelectionCard(
                icon: Icons.work_rounded,
                titleAr: 'أريد تقديم خدمات',
                titleEn: 'I want to offer services',
                subtitleAr: 'كسب المال من مهاراتك',
                subtitleEn: 'Earn money from your skills',
                color: colorScheme.primary,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const SignUpScreen(role: UserRole.provider),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              RoleSelectionCard(
                icon: Icons.shopping_bag_rounded,
                titleAr: 'أريد حجز خدمات',
                titleEn: 'I want to book services',
                subtitleAr: 'احصل على الخدمات التي تحتاجها',
                subtitleEn: 'Get the services you need',
                color: colorScheme.secondary,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const SignUpScreen(role: UserRole.customer),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignInScreen(),
                    ),
                  );
                },
                child: Text(
                  'لديك حساب بالفعل؟ تسجيل الدخول',
                  style: TextStyle(color: colorScheme.primary),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
